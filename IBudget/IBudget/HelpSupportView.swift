import SwiftUI

struct HelpSupportView: View {
    
    @State private var selectedTab = 4
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Title
            Text("Help & Support")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // FAQ Section
                    VStack(alignment: .leading, spacing: 16) {
                        
                        Text("Frequently Asked Questions")
                            .font(.system(size: 15, weight: .semibold))
                        
                        faqRow("How do I create a budget?")
                        faqRow("Can I connect my bank account?")
                        faqRow("How do I export my financial data?")
                        faqRow("Is my financial data secure?")
                        faqRow("How do I cancel my premium subscription?")
                        
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Still Need Help
                    VStack(alignment: .leading, spacing: 16) {
                        
                        Text("Still Need Help?")
                            .font(.system(size: 15, weight: .semibold))
                        
                        Button(action: {
                            // Contact support
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "message")
                                Text("Contact Support")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, minHeight: 52)
                            .background(Color.blue)
                            .cornerRadius(14)
                        }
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
    
    // MARK: FAQ Row
    func faqRow(_ title: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 14))
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.gray.opacity(0.06))
        .cornerRadius(12)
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
    HelpSupportView()
}
