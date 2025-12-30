import SwiftUI

struct SavingsGoalsView: View {
    
    @State private var selectedTab = 2
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            HStack {
                Spacer()
                
                Text("Savings Goals")
                    .font(.system(size: 17, weight: .semibold))
                
                Spacer()
                
                Button(action: {
                    // Add new goal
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
                    
                    savingsGoalCard(
                        title: "Vacation Fund",
                        date: "Dec 2023",
                        current: 1200,
                        total: 2000,
                        percent: 60
                    )
                    
                    savingsGoalCard(
                        title: "New Laptop",
                        date: "Oct 2023",
                        current: 750,
                        total: 1500,
                        percent: 50
                    )
                    
                    savingsGoalCard(
                        title: "Emergency Fund",
                        date: "Mar 2024",
                        current: 3500,
                        total: 5000,
                        percent: 70
                    )
                    
                    Spacer(minLength: 120)
                }
                .padding(.horizontal)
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
    
    // MARK: Savings Goal Card
    func savingsGoalCard(
        title: String,
        date: String,
        current: Int,
        total: Int,
        percent: Int
    ) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            
            HStack {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                
                Spacer()
                
                Text(date)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            
            HStack {
                Text("Progress")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                
                Spacer()
                
                Text("₹\(current) of ₹\(total)")
                    .font(.system(size: 13, weight: .medium))
            }
            
            ProgressView(value: Float(percent), total: 100)
                .tint(.green)
            
            Text("\(percent) % complete")
                .font(.system(size: 12))
                .foregroundColor(.gray)
                .frame(maxWidth: .infinity, alignment: .trailing)
            
            HStack(spacing: 12) {
                
                Button(action: {
                    // Add funds
                }) {
                    Text("Add Funds")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.blue)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(12)
                }
                
                Button(action: {
                    // View details
                }) {
                    Text("View Details")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 44)
                        .background(Color.blue)
                        .cornerRadius(12)
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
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
    SavingsGoalsView()
}
