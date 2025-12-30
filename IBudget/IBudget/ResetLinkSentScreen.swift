import SwiftUI

struct ResetLinkSentScreen: View {
    
    var body: some View {
        ZStack {
            // Background
            Color.white
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                
                // Top Title
                Text("Forgot Password")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.black)
                    .padding(.top, 14)
                
                // Divider Line
                Rectangle()
                    .fill(Color.blue)
                    .frame(height: 2)
                    .padding(.top, 6)
                
                Spacer()
                
                // Success Icon
                ZStack {
                    Circle()
                        .fill(Color.green.opacity(0.15))
                        .frame(width: 70, height: 70)
                    
                    Image(systemName: "checkmark")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.green)
                }
                
                // Title
                Text("Email Sent!")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.black)
                
                // Subtitle
                Text("Check your inbox for the password\nreset link.")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                
                Spacer()
                Spacer()
            }
        }
    }
}

#Preview {
    ResetLinkSentScreen()
}
