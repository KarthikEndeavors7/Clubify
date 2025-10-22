
import Foundation

enum APIError: Error {
    case invalidURL, invalidResponse, httpError(Int, Data?), decodingError(Error), other(Error)
}

final class APIService {
    static let shared = APIService()
    private init() {}
    private let base =  "http://209.38.132.39:3001/api"

    private func makeURL(_ path: String) -> URL? {
        URL(string: base + path)
    }

    // Generic POST: send Encodable body, decode to Decodable response
    func post<T: Encodable, U: Decodable>(path: String, body: T) async throws -> U {
        guard let url = makeURL(path) else { throw APIError.invalidURL }
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.httpBody = try JSONEncoder().encode(body)

        let (data, resp) = try await URLSession.shared.data(for: req)
        guard let http = resp as? HTTPURLResponse else { throw APIError.invalidResponse }

        if (200...299).contains(http.statusCode) {
            do {
                let decoded = try JSONDecoder().decode(U.self, from: data)
                return decoded
            } catch {
                throw APIError.decodingError(error)
            }
        } else {
            throw APIError.httpError(http.statusCode, data)
        }
    }
}


