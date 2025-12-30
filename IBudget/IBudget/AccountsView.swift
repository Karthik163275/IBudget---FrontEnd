import SwiftUI

struct AccountsView: View {
    
    @State private var selectedTab = 4
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            HStack {
                Spacer()
                
                Text("Accounts")
                    .font(.system(size: 17, weight: .semibold))
                
                Spacer()
                
                Button(action: {
                    // Navigate to AddAccountView
                }) {
                    Image(systemName: "plus")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Total Net Worth Card (Placeholder as per screenshot)
                    VStack {
                        Text("Total Net Worth")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, minHeight: 80)
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Section Title
                    HStack {
                        Text("Your Accounts")
                            .font(.system(size: 15, weight: .semibold))
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    // Accounts List
                    VStack(spacing: 12) {
                        
                        accountRow(
                            icon: "building.columns",
                            iconColor: .blue,
                            title: "Main Checking",
                            subtitle: "Bank",
                            amount: "₹2,450.00",
                            amountColor: .green
                        )
                        
                        accountRow(
                            icon: "building.columns",
                            iconColor: .green,
                            title: "Savings",
                            subtitle: "Bank",
                            amount: "₹12,050.00",
                            amountColor: .green
                        )
                        
                        accountRow(
                            icon: "creditcard",
                            iconColor: .purple,
                            title: "Chase Sapphire",
                            subtitle: "Credit Card",
                            amount: "-₹450.20",
                            amountColor: .red
                        )
                        
                        accountRow(
                            icon: "wallet.pass",
                            iconColor: .orange,
                            title: "Cash Wallet",
                            subtitle: "Cash",
                            amount: "₹120.00",
                            amountColor: .green
                        )
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 120)
                }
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
    
    // MARK: Account Row
    func accountRow(
        icon: String,
        iconColor: Color,
        title: String,
        subtitle: String,
        amount: String,
        amountColor: Color
    ) -> some View {
        HStack(spacing: 14) {
            
            Circle()
                .fill(iconColor)
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(amount)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(amountColor)
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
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
    AccountsView()
}
