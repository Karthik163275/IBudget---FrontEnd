import SwiftUI

struct AIInsightsView: View {

    // MARK: Input States
    @State private var monthlyIncome = ""
    @State private var age = ""
    @State private var occupation = ""
    @State private var cityTier = "Tier 1 (Metro)"

    // MARK: Navigation States (AI Actions)
    @State private var goToPredictSpending = false
    @State private var goToSpendingInsights = false
    @State private var goToBudgetAdvice = false
    @State private var goToIncomeCheck = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 18) {

                // MARK: AI Header Card
                VStack(alignment: .leading, spacing: 14) {
                    HStack(alignment: .top, spacing: 14) {

                        ZStack {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color.white.opacity(0.18))
                                .frame(width: 52, height: 52)

                            Image(systemName: "sparkles")
                                .font(.system(size: 24))
                                .foregroundColor(.white)
                        }

                        VStack(alignment: .leading, spacing: 6) {
                            Text("Your Personal Finance AI")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)

                            Text("I can help analyze your spending, predict future expenses, and provide personalized budget advice.")
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.9))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding()
                .background(
                    LinearGradient(
                        colors: [
                            Color(red: 90/255, green: 70/255, blue: 230/255),
                            Color(red: 140/255, green: 80/255, blue: 230/255)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(24)

                // MARK: User Profile Card
                cardHeader(
                    icon: "person",
                    title: "User Profile",
                    subtitle: "Required for better insights"
                )

                // MARK: Monthly Income
                inputCard(
                    title: "Monthly Income (₹)",
                    placeholder: "e.g. 50000",
                    text: $monthlyIncome
                )

                // MARK: Age + City Tier
                HStack(spacing: 14) {

                    inputCard(
                        title: "Age",
                        placeholder: "e.g. 28",
                        text: $age
                    )

                    VStack(alignment: .leading, spacing: 8) {
                        Text("City Tier")
                            .font(.system(size: 14, weight: .medium))

                        Menu {
                            Button("Tier 1 (Metro)") { cityTier = "Tier 1 (Metro)" }
                            Button("Tier 2") { cityTier = "Tier 2" }
                            Button("Tier 3") { cityTier = "Tier 3" }
                        } label: {
                            HStack {
                                Text(cityTier)
                                Spacer()
                                Image(systemName: "chevron.down")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(14)
                        }
                    }
                }

                // MARK: Occupation
                inputCard(
                    title: "Occupation",
                    placeholder: "e.g. Software Engineer",
                    text: $occupation
                )

                // MARK: Current Month Spending
                cardHeader(
                    icon: "wallet.pass",
                    title: "Current Month Spending",
                    subtitle: "Total: ₹0"
                )

                // MARK: AI ACTIONS
                VStack(alignment: .leading, spacing: 14) {
                    Text("AI ACTIONS")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.gray)
                        .padding(.leading, 4)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ],
                        spacing: 16
                    ) {

                        Button {
                            goToPredictSpending = true
                        } label: {
                            aiActionCard(
                                icon: "chart.line.uptrend.xyaxis",
                                title: "Predict Spending",
                                color: .purple
                            )
                        }

                        Button {
                            goToSpendingInsights = true
                        } label: {
                            aiActionCard(
                                icon: "clock",
                                title: "Spending Insights",
                                color: .blue
                            )
                        }

                        Button {
                            goToBudgetAdvice = true
                        } label: {
                            aiActionCard(
                                icon: "checkmark.shield",
                                title: "Budget Advice",
                                color: .green
                            )
                        }

                        Button {
                            goToIncomeCheck = true
                        } label: {
                            aiActionCard(
                                icon: "chart.bar",
                                title: "Income Check",
                                color: .orange
                            )
                        }
                    }
                }

                // MARK: Footer Info
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "questionmark.circle")
                        .foregroundColor(.gray)

                    Text("AI insights are generated based on provided data only")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
                .padding(.top, 10)

                Spacer(minLength: 40)

                // MARK: Hidden Navigation Links
                
//                NavigationLink(
//                    destination: PredictSpendingView(),
//                    isActive: $goToPredictSpending
//                ) { EmptyView() }
//
//                NavigationLink(
//                    destination: SpendingInsightsView(),
//                    isActive: $goToSpendingInsights
//                ) { EmptyView() }
//
//                NavigationLink(
//                    destination: BudgetAdviceView(),
//                    isActive: $goToBudgetAdvice
//                ) { EmptyView() }
//
//                NavigationLink(
//                    destination: IncomeCheckView(),
//                    isActive: $goToIncomeCheck
//                ) { EmptyView() }
                
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("AI Insights")
        .navigationBarTitleDisplayMode(.inline)
    }

// MARK: Reusable Components

    func cardHeader(icon: String, title: String, subtitle: String) -> some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.gray.opacity(0.12))
                    .frame(width: 40, height: 40)

                Image(systemName: icon)
                    .foregroundColor(.gray)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "chevron.down")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(18)
    }

    func inputCard(title: String, placeholder: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .medium))

            TextField(placeholder, text: text)
                .padding()
                .background(Color.gray.opacity(0.08))
                .cornerRadius(14)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(18)
    }

    func aiActionCard(icon: String, title: String, color: Color) -> some View {
        VStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(color)
                .frame(width: 52, height: 52)
                .background(color.opacity(0.15))
                .clipShape(Circle())

            Text(title)
                .font(.system(size: 14, weight: .medium))
        }
        .frame(maxWidth: .infinity, minHeight: 120)
        .background(Color.white)
        .cornerRadius(20)
    }
}

#Preview {
    
        AIInsightsView()
}
