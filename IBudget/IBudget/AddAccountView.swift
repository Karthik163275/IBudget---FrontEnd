import SwiftUI

struct AddAccountView: View {
    
    enum AccountType: String {
        case checking = "Checking"
        case savings = "Savings"
        case credit = "Credit Card"
        case cash = "Cash"
    }
    
    @State private var selectedType: AccountType = .checking
    @State private var accountName = ""
    @State private var balance = ""
    @State private var selectedTab = 4
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Title
            Text("Add Account")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Account Type
                    Text("Account Type")
                        .font(.system(size: 14, weight: .medium))
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible(), spacing: 16),
                        GridItem(.flexible(), spacing: 16)
                    ], spacing: 16) {
                        
                        accountTypeCard(.checking, icon: "building.columns")
                        accountTypeCard(.savings, icon: "banknote")
                        accountTypeCard(.credit, icon: "creditcard")
                        accountTypeCard(.cash, icon: "wallet.pass")
                    }
                    .padding(.horizontal)
                    
                    // Account Name
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Account Name")
                            .font(.system(size: 14, weight: .medium))
                        
                        TextField("e.g. Chase Checking", text: $accountName)
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    // Current Balance
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Current Balance")
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack {
                            Text("₹")
                                .foregroundColor(.gray)
                            
                            TextField("0.00", text: $balance)
                                .keyboardType(.decimalPad)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 120)
                }
            }
            
            // MARK: Add Account Button
            Button(action: {
                // Add account action
            }) {
                Text("Add Account")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal)
            }
            .padding(.bottom, 6)
            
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
    
    // MARK: Account Type Card
    func accountTypeCard(_ type: AccountType, icon: String) -> some View {
        Button {
            selectedType = type
        } label: {
            VStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                    .foregroundColor(selectedType == type ? .blue : .gray)
                
                Text(type.rawValue)
                    .font(.system(size: 14))
                    .foregroundColor(selectedType == type ? .blue : .black)
            }
            .frame(maxWidth: .infinity, minHeight: 90)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(
                        selectedType == type ? Color.blue : Color.clear,
                        lineWidth: 2
                    )
            )
            .cornerRadius(14)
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
    AddAccountView()
}
