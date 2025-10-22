import Foundation

struct AuthStorage {
    private static let key = "clubify_token"
    static func save(token: String) {
        UserDefaults.standard.set(token, forKey: key)
    }
    static func read() -> String? {
        UserDefaults.standard.string(forKey: key)
    }
    static func remove() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
