import SwiftUI

struct RecurringTransactionsView: View {
    
    @State private var selectedTab = 2
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            HStack {
                Spacer()
                
                Text("Recurring")
                    .font(.system(size: 17, weight: .semibold))
                
                Spacer()
                
                Button(action: {
                    // Navigate to Add Recurring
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
                VStack(spacing: 24) {   // ⬅️ MORE SPACE BETWEEN SECTIONS
                    
                    // Upcoming Bills Card
                    HStack(spacing: 14) {
                        Circle()
                            .fill(Color.blue.opacity(0.15))
                            .frame(width: 40, height: 40)
                            .overlay(
                                Image(systemName: "arrow.triangle.2.circlepath")
                                    .foregroundColor(.blue)
                            )
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Upcoming Bills")
                                .font(.system(size: 15, weight: .semibold))
                            
                            Text("You have 3 payments totaling")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                            
                            Text("₹1,260.99 due in the next 7 days.")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.blue)
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Recurring List (extra spacing)
                    VStack(spacing: 16) {   // ⬅️ SPACE BETWEEN ROWS
                        
                        recurringRow(
                            day: "28",
                            month: "Oct",
                            title: "Netflix",
                            subtitle: "Monthly",
                            amount: "₹15.99",
                            amountColor: .black
                        )
                        
                        recurringRow(
                            day: "01",
                            month: "Nov",
                            title: "Salary",
                            subtitle: "Monthly",
                            amount: "+ ₹3,200.00",
                            amountColor: .green
                        )
                        
                        recurringRow(
                            day: "05",
                            month: "Nov",
                            title: "Gym Membership",
                            subtitle: "Monthly",
                            amount: "₹45.00",
                            amountColor: .black
                        )
                        
                        recurringRow(
                            day: "12",
                            month: "Nov",
                            title: "Spotify",
                            subtitle: "Monthly",
                            amount: "₹9.99",
                            amountColor: .black
                        )
                        
                        recurringRow(
                            day: "01",
                            month: "Nov",
                            title: "Rent",
                            subtitle: "Monthly",
                            amount: "₹1,200.00",
                            amountColor: .black
                        )
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 120)
                }
                .padding(.top, 8)   // ⬅️ TOP BREATHING SPACE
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
    
    // MARK: Recurring Row
    func recurringRow(
        day: String,
        month: String,
        title: String,
        subtitle: String,
        amount: String,
        amountColor: Color
    ) -> some View {
        HStack(spacing: 14) {
            
            VStack(spacing: 2) {
                Text(month)
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
                
                Text(day)
                    .font(.system(size: 18, weight: .bold))
            }
            .frame(width: 44, height: 44)
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 6) {   // ⬅️ MORE TEXT SPACING
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                
                HStack(spacing: 4) {
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                    
                    Text(subtitle)
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            Text(amount)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(amountColor)
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()                 // ⬅️ INNER SPACE
        .background(Color.white)
        .cornerRadius(16)          // ⬅️ Matches other screens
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
    RecurringTransactionsView()
}
