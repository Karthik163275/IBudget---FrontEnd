import SwiftUI

struct MainTabContainerView: View {

    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {

            // MARK: - Dashboard
            DashboardView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
                .tag(0)

            // MARK: - Transactions
            TransactionsView()
                .tabItem {
                    Image(systemName: "list.bullet")
                    Text("Transactions")
                }
                .tag(1)

            // MARK: - Budgets (TAB ROOT → no back button)
            NavigationStack {
                BudgetsView()
                    .navigationBarBackButtonHidden(true)
            }
            .tabItem {
                Image(systemName: "creditcard")
                Text("Budgets")
            }
            .tag(2)

            // MARK: - AI Insights
            AIInsightsView()
                .tabItem {
                    Image(systemName: "sparkles")
                    Text("Insights")
                }
                .tag(3)

            // MARK: - Profile
            ProfileView()
                .tabItem {
                    Image(systemName: "person")
                    Text("Profile")
                }
                .tag(4)
        }
    }
}

#Preview {
    MainTabContainerView()
}
