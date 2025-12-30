import SwiftUI

struct ForgotPasswordScreen: View {
    
    @State private var email: String = ""
    
    var body: some View {
        ZStack {

            // Background
            Color.white
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 24) {

                // Title
                Text("Reset Your Password")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.horizontal, 24)
                    .padding(.top, 10)
                
                // Subtitle
                Text("Enter your email address and we'll send you a link to reset your password.")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .padding(.horizontal, 24)
                
                // Email Field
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
                
                // Send Reset Link Button (Static)
                Button(action: {
                    // Static UI – no navigation
                }) {
                    Text("Send Reset Link")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .background(Color.blue)
                        .cornerRadius(14)
                }
                .padding(.horizontal, 24)
                .padding(.top, 10)
                
                Spacer()
            }
        }
    }
}

#Preview {
    ForgotPasswordScreen()
}
