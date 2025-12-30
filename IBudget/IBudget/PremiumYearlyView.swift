import SwiftUI

struct PremiumYearlyView: View {
    
    @State private var selectedTab = 4
    
    var body: some View {
        VStack(spacing: 0) {
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    Text("Premium")
                        .font(.system(size: 17, weight: .semibold))
                        .padding(.top, 12)
                    
                    // Premium Card
                    VStack(spacing: 20) {
                        
                        Circle()
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 56, height: 56)
                            .overlay(
                                Image(systemName: "star")
                                    .font(.system(size: 24))
                                    .foregroundColor(.white)
                            )
                        
                        Text("Upgrade to Premium")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Unlock powerful features to take control of your finances")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                        
                        Text("₹ 1,099 / year")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Save 33%")
                            .font(.system(size: 12, weight: .medium))
                            .padding(.horizontal, 12)
                            .padding(.vertical, 4)
                            .background(Color.white.opacity(0.25))
                            .cornerRadius(10)
                            .foregroundColor(.white)
                        
                        // ✅ Updated Gradient Button
                        Button(action: {
                            // Start free trial
                        }) {
                            Text("Start 7-Day Free Trial")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, minHeight: 48)
                                .background(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color.white.opacity(0.9),
                                            Color.blue
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(14)
                        }
                        
                        Text("Cancel anytime. No commitment required.")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(20)
                    .padding(.horizontal)
                    
                    premiumFeatures
                    
                    termsText
                    
                    Spacer(minLength: 120)
                }
            }
            
            bottomTabBar
        }
        .background(Color(.systemGroupedBackground))
    }
    
    var premiumFeatures: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Premium Features")
                .font(.system(size: 16, weight: .semibold))
            
            featureRow("Unlimited budgets and categories")
            featureRow("Advanced financial insights")
            featureRow("Debt payoff planning")
            featureRow("Custom financial goals")
            featureRow("Export data to Excel/CSV")
            featureRow("Premium customer support")
            featureRow("No advertisements")
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .padding(.horizontal)
    }
    
    var termsText: some View {
        Text("By subscribing, you agree to our Terms of Service and Privacy Policy. Subscriptions automatically renew unless auto-renewal is turned off at least 24 hours before the end of the current period.")
            .font(.system(size: 12))
            .foregroundColor(.gray)
            .multilineTextAlignment(.center)
            .padding(.horizontal)
    }
    
    func featureRow(_ text: String) -> some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color.green.opacity(0.15))
                .frame(width: 24, height: 24)
                .overlay(
                    Image(systemName: "checkmark")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.green)
                )
            Text(text).font(.system(size: 14))
            Spacer()
        }
    }
    
    var bottomTabBar: some View {
        HStack {
            tabItem("house", "Dashboard", 0)
            tabItem("list.bullet", "Transactions", 1)
            tabItem("creditcard", "Budgets", 2)
            tabItem("chart.bar", "Insights", 3)
            tabItem("person.fill", "Profile", 4)
        }
        .padding(.vertical, 8)
        .background(Color.white)
        .shadow(color: .black.opacity(0.05), radius: 5, y: -2)
    }
    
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
    PremiumYearlyView()
}
