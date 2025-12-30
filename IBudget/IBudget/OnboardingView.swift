import SwiftUI

struct OnboardingView: View {

    @State private var step: Int = 0

    var body: some View {
        VStack {

            Spacer()

            // MARK: Illustration
            ZStack {
                Circle()
                    .fill(
                        step == 0 ? Color.blue.opacity(0.08)
                        : step == 1 ? Color.green.opacity(0.08)
                        : step == 2 ? Color.purple.opacity(0.08)
                        : Color.orange.opacity(0.08)
                    )
                    .frame(width: 260, height: 260)

                Image(systemName:
                    step == 0 ? "square.grid.2x2" :
                    step == 1 ? "creditcard" :
                    step == 2 ? "chart.pie" :
                    "target"
                )
                .font(.system(size: 44))
                .foregroundColor(
                    step == 0 ? .blue :
                    step == 1 ? .green :
                    step == 2 ? .purple :
                    .orange
                )
            }

            Spacer().frame(height: 40)

            // MARK: Title
            Text(
                step == 0 ? "Your Financial\nCommand Center" :
                step == 1 ? "Track Every Penny" :
                step == 2 ? "Smart Budgeting" :
                "Reach Your Goals"
            )
            .font(.system(size: 26, weight: .bold))
            .multilineTextAlignment(.center)

            Spacer().frame(height: 16)

            // MARK: Subtitle
            Text(
                step == 0 ?
                "See all your finances in one place.\nTrack income, expenses, and net\nworth at a glance."
                :
                step == 1 ?
                "Easily log transactions, categorize\nspending, and spot habits before\nthey become problems."
                :
                step == 2 ?
                "Set monthly limits for categories\nand get notified when you're close\nto overspending."
                :
                "Save for a vacation, a new car, or a\nrainy day. Watch your progress\ngrow over time."
            )
            .font(.system(size: 15))
            .foregroundColor(.gray)
            .multilineTextAlignment(.center)
            .lineSpacing(4)

            Spacer().frame(height: 24)

            // MARK: Page Indicator
            HStack(spacing: 8) {
                ForEach(0..<4, id: \.self) { index in
                    Circle()
                        .fill(index == step ? Color.blue : Color.gray.opacity(0.3))
                        .frame(width: 8, height: 8)
                }
            }

            Spacer().frame(height: 40)

            // MARK: Next Button (Static progression only)
            Button {
                if step < 3 {
                    step += 1
                }
            } label: {
                Text(step == 3 ? "Get Started" : "Next")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 54)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal)

            Spacer().frame(height: 14)

            // MARK: Skip Button (Static)
            if step < 3 {
                Button {
                    // Static UI – no navigation
                } label: {
                    Text("Skip")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(14)
                }
                .padding(.horizontal)
            }

            Spacer().frame(height: 24)
        }
        .background(Color.white)
    }
}

#Preview {
    OnboardingView()
}
