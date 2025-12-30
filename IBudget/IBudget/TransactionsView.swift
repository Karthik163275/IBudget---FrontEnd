import SwiftUI

struct TransactionsView: View {
    
    @State private var selectedFilter: FilterType = .all
    
    enum FilterType {
        case all, income, expense
    }
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Main Content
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
                    
                    // Filter Tabs
                    HStack(spacing: 12) {
                        filterButton(title: "All", type: .all)
                        filterButton(title: "Income", type: .income)
                        filterButton(title: "Expenses", type: .expense)
                    }
                    .padding(.horizontal)
                    
                    // Transactions List
                    VStack(spacing: 0) {
                        transactionRow(
                            isIncome: false,
                            title: "Grocery Shopping",
                            category: "Food",
                            date: "Today",
                            amount: "-₹ 89.50"
                        )
                        
                        Divider()
                        
                        transactionRow(
                            isIncome: true,
                            title: "Salary Deposit",
                            category: "Income",
                            date: "Yesterday",
                            amount: "+₹ 3,200.00"
                        )
                        
                        Divider()
                        
                        transactionRow(
                            isIncome: false,
                            title: "Netflix Subscription",
                            category: "Entertainment",
                            date: "Jun 15",
                            amount: "-₹ 15.99"
                        )
                        
                        Divider()
                        
                        transactionRow(
                            isIncome: true,
                            title: "Freelance Payment",
                            category: "Income",
                            date: "Jun 14",
                            amount: "+₹ 750.00"
                        )
                        
                        Divider()
                        
                        transactionRow(
                            isIncome: false,
                            title: "Restaurant",
                            category: "Food",
                            date: "Jun 13",
                            amount: "-₹ 45.80"
                        )
                        
                        Divider()
                        
                        transactionRow(
                            isIncome: false,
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
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
    }
    
    // MARK: Filter Button
    func filterButton(title: String, type: FilterType) -> some View {
        Button {
            selectedFilter = type
        } label: {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(selectedFilter == type ? .white : .black)
                .frame(maxWidth: .infinity, minHeight: 36)
                .background(
                    selectedFilter == type ? Color.blue : Color.gray.opacity(0.1)
                )
                .cornerRadius(10)
        }
    }
    
    // MARK: Transaction Row
    func transactionRow(
        isIncome: Bool,
        title: String,
        category: String,
        date: String,
        amount: String
    ) -> some View {
        HStack(spacing: 12) {
            
            Circle()
                .fill((isIncome ? Color.green : Color.red).opacity(0.15))
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: isIncome ? "arrow.up" : "arrow.down")
                        .foregroundColor(isIncome ? .green : .red)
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
                .foregroundColor(isIncome ? .green : .red)
        }
        .padding()
    }
}

