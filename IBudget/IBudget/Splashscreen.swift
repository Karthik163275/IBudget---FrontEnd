import SwiftUI

struct IntroSplashView: View {

    @State private var animate = false

    var body: some View {
        ZStack {

            // Background
            LinearGradient(
                colors: [Color.blue.opacity(0.08), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack {

                Spacer()

                // Logo
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.blue)
                        .frame(width: 80, height: 80)
                        .shadow(
                            color: Color.blue.opacity(0.35),
                            radius: 18,
                            y: 10
                        )

                    Image(systemName: "plus")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.white)
                }
                .scaleEffect(animate ? 1.1 : 0.95)
                .opacity(animate ? 1.0 : 0.85)
                .animation(
                    .easeInOut(duration: 1.2)
                        .repeatForever(autoreverses: true),
                    value: animate
                )

                Spacer().frame(height: 24)

                Text("Smart Finance")
                    .font(.system(size: 26, weight: .bold))

                Text("Your personal finance assistant")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)

                Spacer()

                // Get Started Button (Static)
                Button {
                    // Static UI – no navigation
                } label: {
                    Text("Get Started")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(Color.blue)
                        .cornerRadius(16)
                        .shadow(
                            color: Color.blue.opacity(0.3),
                            radius: 10,
                            y: 6
                        )
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            animate = true
        }
    }
}

#Preview {
    IntroSplashView()
}
