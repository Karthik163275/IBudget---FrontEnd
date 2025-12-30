import SwiftUI

struct LoginScreen: View {

    @State private var email: String = ""
    @State private var password: String = ""

    var body: some View {
        ZStack {

            // Background
            Color.white
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {

                // Welcome Text
                Text("Welcome Back!")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.horizontal, 24)

                // Email Field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Email")
                        .font(.system(size: 14, weight: .medium))

                    TextField("email@example.com", text: $email)
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
                .padding(.horizontal, 24)

                // Password Field
                VStack(alignment: .leading, spacing: 8) {
                    Text("Password")
                        .font(.system(size: 14, weight: .medium))

                    SecureField("Enter your password", text: $password)
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                }
                .padding(.horizontal, 24)

                // Forgot Password (Static)
                HStack {
                    Spacer()
                    Text("Forgot Password?")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.blue)
                }
                .padding(.horizontal, 24)

                // Log In Button (Static)
                Button {
                    // Static UI – no action
                } label: {
                    Text("Log In")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .background(Color.blue)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 24)
                .padding(.top, 10)

                // Sign Up Section (Static)
                HStack(spacing: 4) {
                    Spacer()
                    Text("Don't have an account?")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)

                    Text("Sign Up")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.blue)
                    Spacer()
                }
                .padding(.top, 6)

                Spacer()
            }
        }
    }
}

#Preview {
    LoginScreen()
}
