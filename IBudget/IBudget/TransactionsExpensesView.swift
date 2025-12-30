import SwiftUI

struct TransactionsExpensesView: View {
    
    @State private var selectedTab = 1
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    
                    // Top Bar
                    HStack {
                        Spacer()
                        
                        Text("Transactions")
                            .font(.system(size: 17, weight: .semibold))
                        
                        Spacer()
                        
                        Image(systemName: "line.3.horizontal.decrease")
                            .foregroundColor(.black)
                    }
                    .padding(.top, 12)
                    .padding(.horizontal)
                    
                    // Filter Buttons
                    HStack(spacing: 12) {
                        filterButton(title: "All", isSelected: false)
                        filterButton(title: "Income", isSelected: false)
                        filterButton(title: "Expenses", isSelected: true)
                    }
                    .padding(.horizontal)
                    
                    // Expenses Transactions Card
                    VStack(spacing: 0) {
                        
                        expenseRow(
                            title: "Grocery Shopping",
                            category: "Food",
                            date: "Today",
                            amount: "-₹ 89.50"
                        )
                        
                        Divider()
                        
                        expenseRow(
                            title: "Netflix Subscription",
                            category: "Entertainment",
                            date: "Jun 15",
                            amount: "-₹ 15.99"
                        )
                        
                        Divider()
                        
                        expenseRow(
                            title: "Restaurant",
                            category: "Food",
                            date: "Jun 13",
                            amount: "-₹ 45.80"
                        )
                        
                        Divider()
                        
                        expenseRow(
                            title: "Gas Station",
                            category: "Transport",
                            date: "Jun 12",
                            amount: "-₹ 35.50"
                        )
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 80)
                }
            }
            
            // MARK: Bottom Tab Bar
            HStack {
                tabItem(icon: "house", title: "Dashboard", index: 0)
                tabItem(icon: "list.bullet", title: "Transactions", index: 1)
                tabItem(icon: "creditcard", title: "Budgets", index: 2)
                tabItem(icon: "chart.bar", title: "Insights", index: 3)
                tabItem(icon: "person", title: "Profile", index: 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Filter Button
    func filterButton(title: String, isSelected: Bool) -> some View {
        Text(title)
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(isSelected ? .white : .black)
            .frame(maxWidth: .infinity, minHeight: 36)
            .background(isSelected ? Color.red : Color.gray.opacity(0.1))
            .cornerRadius(10)
    }
    
    // MARK: Expense Row
    func expenseRow(
        title: String,
        category: String,
        date: String,
        amount: String
    ) -> some View {
        HStack(spacing: 12) {
            
            Circle()
                .fill(Color.red.opacity(0.15))
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "arrow.down")
                        .foregroundColor(.red)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                
                Text("\(category)  •  \(date)")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(amount)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.red)
        }
        .padding()
    }
    
    // MARK: Bottom Tab Item
    func tabItem(icon: String, title: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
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
}

#Preview {
    TransactionsExpensesView()
}
