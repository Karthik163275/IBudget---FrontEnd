import SwiftUI

struct TransactionsIncomeView: View {
    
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
                        filterButton(title: "Income", isSelected: true)
                        filterButton(title: "Expenses", isSelected: false)
                    }
                    .padding(.horizontal)
                    
                    // Income Transactions Card
                    VStack(spacing: 0) {
                        
                        incomeRow(
                            title: "Salary Deposit",
                            date: "Yesterday",
                            amount: "+₹ 3,200.00"
                        )
                        
                        Divider()
                        
                        incomeRow(
                            title: "Freelance Payment",
                            date: "Jun 14",
                            amount: "+₹ 750.00"
                        )
                        
                        Divider()
                        
                        incomeRow(
                            title: "Interest",
                            date: "Jun 10",
                            amount: "+₹ 12.33"
                        )
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 24)
                }
            }
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Filter Button
    func filterButton(title: String, isSelected: Bool) -> some View {
        Text(title)
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(isSelected ? .white : .black)
            .frame(maxWidth: .infinity, minHeight: 36)
            .background(isSelected ? Color.green : Color.gray.opacity(0.1))
            .cornerRadius(10)
    }
    
    // MARK: Income Row
    func incomeRow(title: String, date: String, amount: String) -> some View {
        HStack(spacing: 12) {
            
            Circle()
                .fill(Color.green.opacity(0.15))
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "arrow.up")
                        .foregroundColor(.green)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                
                Text("Income  •  \(date)")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(amount)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.green)
        }
        .padding()
    }
}

#Preview {
    TransactionsIncomeView()
}
