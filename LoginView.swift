

/* safe code
import SwiftUI

struct IdentifiableError: Identifiable {
    let id = UUID()
    let message: String
}

struct LoginView: View {
    @StateObject private var vm = AuthViewModel()
    @State private var isPasswordVisible = false
    @State private var navigate = false
    @State private var showValidationErrors = false
    @State private var showLoginError = false

    var body: some View {
        NavigationView {
            ZStack {
        
                Image("Sports")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()

          
                LinearGradient(
                    gradient: Gradient(colors: [.black.opacity(0.6), .black.opacity(0.2)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 28) {
                    Spacer(minLength: 40)

            
                    VStack(spacing: 16) {
                        Image(systemName: "sportscourt.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.blue)
                            .shadow(radius: 8)

                        Text("Clubify")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)

                        Text("Welcome Back")
                            .font(.system(size: 18))
                            .foregroundColor(.white.opacity(0.9))

                        Text("Please enter your details to continue")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.7))
                    }

            
                    VStack(alignment: .leading, spacing: 14) {
                   
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "envelope.fill")
                                    .foregroundColor(.gray)
                                TextField("Email address", text: $vm.email)
                                    .keyboardType(.emailAddress)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                    .multilineTextAlignment(.leading)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 14)
                            .background(Color.white.opacity(0.95))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(showValidationErrors && (vm.email.isEmpty || !vm.email.contains("@")) ? Color.red : Color.clear, lineWidth: 1.5)
                            )

                            if showValidationErrors && (vm.email.isEmpty || !vm.email.contains("@")) {
                                HStack(spacing: 4) {
                                    Image(systemName: "exclamationmark.circle.fill")
                                        .foregroundColor(.red)
                                    Text("Please provide a valid email")
                                        .foregroundColor(.red)
                                        .font(.system(size: 13))
                                }
                                .padding(.leading, 6)
                            }
                        }

                
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "lock.fill")
                                    .foregroundColor(.gray)

                                if isPasswordVisible {
                                    TextField("Password", text: $vm.password)
                                        .multilineTextAlignment(.leading)
                                } else {
                                    SecureField("Password", text: $vm.password)
                                        .multilineTextAlignment(.leading)
                                }

                                Button(action: { isPasswordVisible.toggle() }) {
                                    Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 14)
                            .background(Color.white.opacity(0.95))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(showValidationErrors && vm.password.isEmpty ? Color.red : Color.clear, lineWidth: 1.5)
                            )

                            if showValidationErrors && vm.password.isEmpty {
                                HStack(spacing: 4) {
                                    Image(systemName: "exclamationmark.circle.fill")
                                        .foregroundColor(.red)
                                    Text("Password is required")
                                        .foregroundColor(.red)
                                        .font(.system(size: 13))
                                }
                                .padding(.leading, 6)
                            }
                        }
                    }
                    .frame(maxWidth: 340)

        
                    if vm.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .padding(.top, 6)
                    }

               
                    Button {
                        showValidationErrors = true
                        guard !vm.email.isEmpty, vm.email.contains("@"), !vm.password.isEmpty else { return }

                        Task {
                            vm.isLoading = true
                            await vm.login()
                            vm.isLoading = false

                         
                            print("Login complete → isLoggedIn: \(vm.isLoggedIn), error: \(vm.errorMessage ?? "none")")

                            if vm.isLoggedIn {
                                navigate = true
                            } else {
                                showLoginError = true
                            }
                        }
                    } label: {
                        Text("Continue")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: 340)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                            .shadow(radius: 6)
                    }
                    .disabled(vm.isLoading)

                    // MARK: - Inline error message
                    if showLoginError, let message = vm.errorMessage {
                        Text(message)
                            .foregroundColor(.red)
                            .font(.system(size: 14))
                            .padding(.top, 4)
                    }

         
                    Button(action: {}) {
                        Text("Forgot Password?")
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                            .underline()
                    }

                    Spacer(minLength: 60)
                }
                .padding(.horizontal)
                .frame(maxWidth: .infinity)
            }
            .navigationBarHidden(true)

            // Navigation link to next screen
            NavigationLink(destination: ClubsView(), isActive: $navigate) { EmptyView() }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

*/

import SwiftUI

struct IdentifiableError: Identifiable {
let id = UUID()
let message: String
}

struct LoginView: View {
@StateObject private var vm = AuthViewModel()
@State private var isPasswordVisible = false
@State private var navigate = false
@State private var showValidationErrors = false
@State private var showLoginError = false

var body: some View {
    NavigationView {
        ZStack {
            Image("Sports")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            LinearGradient(
                gradient: Gradient(colors: [.black.opacity(0.6), .black.opacity(0.2)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {
                Spacer(minLength: 40)

                VStack(spacing: 16) {
                    Image(systemName: "sportscourt.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.blue)
                        .shadow(radius: 8)

                    Text("Clubify")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)

                    Text("Welcome Back")
                        .font(.system(size: 18))
                        .foregroundColor(.white.opacity(0.9))

                    Text("Please enter your details to continue")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                }

                VStack(alignment: .leading, spacing: 14) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Image(systemName: "envelope.fill")
                                .foregroundColor(.gray)
                            TextField("Email address", text: $vm.email)
                                .keyboardType(.emailAddress)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled(true)
                                .multilineTextAlignment(.leading)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 14)
                        .background(Color.white.opacity(0.95))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(showValidationErrors && (vm.email.isEmpty || !vm.email.contains("@")) ? Color.red : Color.clear, lineWidth: 1.5)
                        )

                        if showValidationErrors && (vm.email.isEmpty || !vm.email.contains("@")) {
                            HStack(spacing: 4) {
                                Image(systemName: "exclamationmark.circle.fill")
                                    .foregroundColor(.red)
                                Text("Please provide a valid email")
                                    .foregroundColor(.red)
                                    .font(.system(size: 13))
                            }
                            .padding(.leading, 6)
                        }
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.gray)

                            if isPasswordVisible {
                                TextField("Password", text: $vm.password)
                                    .multilineTextAlignment(.leading)
                            } else {
                                SecureField("Password", text: $vm.password)
                                    .multilineTextAlignment(.leading)
                            }

                            Button(action: { isPasswordVisible.toggle() }) {
                                Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 14)
                        .background(Color.white.opacity(0.95))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(showValidationErrors && vm.password.isEmpty ? Color.red : Color.clear, lineWidth: 1.5)
                        )

                        if showValidationErrors && vm.password.isEmpty {
                            HStack(spacing: 4) {
                                Image(systemName: "exclamationmark.circle.fill")
                                    .foregroundColor(.red)
                                Text("Password is required")
                                    .foregroundColor(.red)
                                    .font(.system(size: 13))
                            }
                            .padding(.leading, 6)
                        }
                    }
                }
                .frame(maxWidth: 340)

                if vm.isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .padding(.top, 6)
                }

                Button {
                    showValidationErrors = true
                    guard !vm.email.isEmpty, vm.email.contains("@"), !vm.password.isEmpty else { return }

                    Task {
                        vm.isLoading = true
                        await vm.login()
                        vm.isLoading = false

                        print("Login complete → isLoggedIn: \(vm.isLoggedIn), error: \(vm.errorMessage ?? "none")")

                    
                        if vm.isLoggedIn || (vm.errorMessage == "Login successful") {
                            navigate = true
                        } else {
                            showLoginError = true
                        }
                    }
                } label: {
                    Text("Continue")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: 340)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                        .shadow(radius: 6)
                }
                .disabled(vm.isLoading)

                if showLoginError, let message = vm.errorMessage {
                    Text(message)
                        .foregroundColor(.red)
                        .font(.system(size: 14))
                        .padding(.top, 4)
                }

                Button(action: {}) {
                    Text("Forgot Password?")
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                        .underline()
                }

                Spacer(minLength: 60)
            }
            .padding(.horizontal)
            .frame(maxWidth: .infinity)
        }
        .navigationBarHidden(true)
        .background(
            NavigationLink(destination: ClubsView(), isActive: $navigate) {
                EmptyView()
            }
        )
    }
    .navigationViewStyle(StackNavigationViewStyle())
}
}
