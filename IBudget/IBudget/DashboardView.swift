import SwiftUI

struct DashboardView: View {

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Header
            VStack(alignment: .leading, spacing: 16) {

                HStack {
                    VStack(alignment: .leading) {
                        Text("Dashboard")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)

                        Text("June 2023")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.8))
                    }

                    Spacer()

                    HStack(spacing: 12) {
                        headerCircle("arrow.up")
                        headerCircle("arrow.down")
                    }
                }

                Text("Current Balance")
                    .font(.system(size: 13))
                    .foregroundColor(.white.opacity(0.8))

                Text("₹ 4,285.75")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                HStack(spacing: 12) {
                    balanceCard("Income", "+ ₹ 6,200.00")
                    balanceCard("Expenses", "- ₹ 1,914.25")
                }
            }
            .padding()
            .background(Color.blue)

            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Quick Actions")
                            .font(.system(size: 14, weight: .medium))

                        HStack(spacing: 20) {

                            quickActionLarge("arrow.up", "Add\nIncome", .green)
                            quickActionLarge("arrow.down", "Add\nExpense", .red)
                            quickActionLarge("line.3.horizontal", "Budgets", .blue)
                            quickActionLarge("sparkles", "AI\nInsights", .purple)
                        }
                    }
                    .dashboardCard()

                    Spacer(minLength: 120)
                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: Components
    func headerCircle(_ icon: String) -> some View {
        Image(systemName: icon)
            .font(.system(size: 14, weight: .bold))
            .foregroundColor(.white)
            .frame(width: 32, height: 32)
            .background(Color.white.opacity(0.2))
            .clipShape(Circle())
    }

    func balanceCard(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.8))
            Text(value)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white.opacity(0.2))
        .cornerRadius(14)
    }

    func quickActionLarge(_ icon: String, _ title: String, _ color: Color) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(color)
                .frame(width: 54, height: 54)
                .background(color.opacity(0.15))
                .clipShape(Circle())

            Text(title)
                .font(.system(size: 12, weight: .medium))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: Card Modifier
extension View {
    func dashboardCard() -> some View {
        self
            .padding()
            .background(Color.white)
            .cornerRadius(16)
    }
}

#Preview {
    DashboardView()
}
