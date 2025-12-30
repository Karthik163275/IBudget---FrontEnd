import SwiftUI

struct BudgetsView: View {

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Header (Static)
            HStack {

                Text("Budgets")
                    .font(.system(size: 17, weight: .semibold))

                Spacer()

                Image(systemName: "plus")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.blue)
            }
            .padding()
            .background(Color.white)

            Divider()

            // MARK: - Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {

                    // MARK: Monthly Overview
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Monthly Overview")
                                .font(.system(size: 14, weight: .medium))

                            Spacer()

                            Text("June 2023")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        }

                        HStack {
                            overviewItem("Total Budget", "₹1,100.00")
                            overviewItem("Spent", "₹965.00")
                            overviewItem("Remaining", "₹135.00")
                        }

                        ProgressView(value: 0.88)
                            .tint(.blue)

                        Text("88% of budget used")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    .card()

                    // MARK: Budget Categories
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Budget Categories")
                            .font(.system(size: 14, weight: .medium))

                        budgetRow(
                            title: "Food & Dining",
                            spent: 420,
                            limit: 500,
                            percent: 0.84,
                            overspent: false
                        )

                        budgetRow(
                            title: "Transportation",
                            spent: 150,
                            limit: 200,
                            percent: 0.75,
                            overspent: false
                        )

                        budgetRow(
                            title: "Entertainment",
                            spent: 85,
                            limit: 100,
                            percent: 0.85,
                            overspent: false
                        )

                        budgetRow(
                            title: "Shopping",
                            spent: 310,
                            limit: 300,
                            percent: 1.03,
                            overspent: true
                        )
                    }
                    .card()

                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Monthly Overview Item
    func overviewItem(_ title: String, _ value: String) -> some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.gray)

            Text(value)
                .font(.system(size: 14, weight: .semibold))
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Budget Row
    func budgetRow(
        title: String,
        spent: Int,
        limit: Int,
        percent: Double,
        overspent: Bool
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {

            HStack {
                Text(title)
                    .font(.system(size: 14, weight: .medium))

                Spacer()

                Text("₹\(spent) / ₹\(limit)")
                    .font(.system(size: 13))
            }

            ProgressView(value: percent)
                .tint(overspent ? .red : .blue)

            HStack {
                Text(overspent ? "Overspent" : "\(Int(percent * 100))% used")
                    .font(.system(size: 12))
                    .foregroundColor(overspent ? .red : .gray)

                Spacer()

                Text(overspent ? "₹-10 left" : "₹\(limit - spent) left")
                    .font(.system(size: 12))
                    .foregroundColor(overspent ? .red : .gray)
            }
        }
        .padding(.top, 8)
    }
}

// MARK: - Card Modifier
extension View {
    func card() -> some View {
        self
            .padding()
            .background(Color.white)
            .cornerRadius(16)
    }
}

#Preview {
    BudgetsView()
}
