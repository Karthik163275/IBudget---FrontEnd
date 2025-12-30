import SwiftUI

struct NotificationsView: View {
    
    @State private var selectedTab = 4
    
    // Toggles
    @State private var budgetAlerts = true
    @State private var paymentDue = true
    @State private var monthlyReport = true
    
    @State private var smartTips = false
    @State private var marketing = false
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            Text("Notifications")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Transaction Notifications Card
                    VStack(alignment: .leading, spacing: 16) {
                        
                        Text("Transaction Notifications")
                            .font(.system(size: 15, weight: .semibold))
                        
                        Text("Get notified about your financial activities")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                        
                        Divider()
                        
                        toggleRow(
                            title: "Budget Alerts",
                            subtitle: "When you're close to budget limits",
                            isOn: $budgetAlerts
                        )
                        
                        Divider()
                        
                        toggleRow(
                            title: "Payment Due",
                            subtitle: "Reminders for upcoming payments",
                            isOn: $paymentDue
                        )
                        
                        Divider()
                        
                        toggleRow(
                            title: "Monthly Report",
                            subtitle: "Monthly summary of your finances",
                            isOn: $monthlyReport
                        )
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Other Notifications Card
                    VStack(alignment: .leading, spacing: 16) {
                        
                        Text("Other Notifications")
                            .font(.system(size: 15, weight: .semibold))
                        
                        Text("Control other app notifications")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                        
                        Divider()
                        
                        toggleRow(
                            title: "Smart Tips",
                            subtitle: "Personalized financial advice",
                            isOn: $smartTips
                        )
                        
                        Divider()
                        
                        toggleRow(
                            title: "Marketing",
                            subtitle: "News and promotional",
                            isOn: $marketing
                        )
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 120)
                }
                .padding(.top, 8)
            }
            
            // MARK: Bottom Tab Bar
            HStack {
                tabItem("house", "Dashboard", 0)
                tabItem("list.bullet", "Transactions", 1)
                tabItem("creditcard", "Budgets", 2)
                tabItem("chart.bar", "Insights", 3)
                tabItem("person.fill", "Profile", 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Toggle Row
    func toggleRow(
        title: String,
        subtitle: String,
        isOn: Binding<Bool>
    ) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Toggle("", isOn: isOn)
                .labelsHidden()
                .tint(.green)
        }
    }
    
    // MARK: Bottom Tab Item
    func tabItem(_ icon: String, _ title: String, _ index: Int) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(selectedTab == index ? .blue : .gray)
            
            Text(title)
                .font(.system(size: 11))
                .foregroundColor(selectedTab == index ? .blue : .gray)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NotificationsView()
}
