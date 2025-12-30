import SwiftUI

struct CreateAccountScreen: View {
    
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    
    var body: some View {
        ZStack {
            // Background
            Color.white
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 24) {
                
                // Top Title
                HStack {
                    Spacer()
                    Text("Create Account")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.black)
                    Spacer()
                }
                .padding(.top, 10)
                
                // Main Title
                Text("Join Smart Finance")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.horizontal, 24)
                    .padding(.top, 10)
                
                // Full Name
                VStack(alignment: .leading, spacing: 8) {
                    Text("Full Name")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black)
                    
                    TextField("John Doe", text: $fullName)
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                        .autocapitalization(.words)
                }
                .padding(.horizontal, 24)
                
                // Email
                VStack(alignment: .leading, spacing: 8) {
                    Text("Email")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black)
                    
                    TextField("email@example.com", text: $email)
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
                .padding(.horizontal, 24)
                
                // Password
                VStack(alignment: .leading, spacing: 8) {
                    Text("Password")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.black)
                    
                    SecureField("Create a password", text: $password)
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                }
                .padding(.horizontal, 24)
                
                // Terms & Privacy
                Text("By signing up, you agree to our Terms of Service and Privacy Policy.")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                    .padding(.horizontal, 24)
                    .padding(.top, 4)
                
                // Create Account Button (Static)
                Button(action: {
                    // Static UI – no navigation
                }) {
                    Text("Create Account")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .background(Color.blue)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 24)
                .padding(.top, 10)
                
                // Sign In (Static)
                HStack(spacing: 4) {
                    Spacer()
                    Text("Already have an account?")
                        .font(.system(size: 14))
                        .foregroundColor(.gray)
                    
                    Text(" Log In")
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
    CreateAccountScreen()
}
