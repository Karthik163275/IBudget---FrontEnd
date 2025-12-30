import SwiftUI

enum AppTab: Int {
    case dashboard
    case transactions
    case budgets
    case insights
    case profile
}

struct CustomTabBarView: View {

    @Binding var selectedTab: AppTab

    var body: some View {
        HStack {
            tabItem(icon: "house.fill", tab: .dashboard)
            tabItem(icon: "list.bullet", tab: .transactions)
            tabItem(icon: "creditcard.fill", tab: .budgets)
            tabItem(icon: "chart.bar.fill", tab: .insights)
            tabItem(icon: "person.fill", tab: .profile)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.08), radius: 20, y: 8)
        )
        .padding(.horizontal, 24)
        .padding(.bottom, 12)
    }

    private func tabItem(icon: String, tab: AppTab) -> some View {
        Button {
            withAnimation(.interpolatingSpring(stiffness: 300, damping: 18)) {
                selectedTab = tab
            }
        } label: {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(selectedTab == tab ? .blue : .gray)
                .scaleEffect(selectedTab == tab ? 1.25 : 1.0)
                .frame(maxWidth: .infinity)
        }
    }
}
