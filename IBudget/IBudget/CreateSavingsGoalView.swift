import SwiftUI

struct CreateSavingsGoalView: View {

    @State private var selectedIcon = "Vacation"
    @State private var targetAmount = ""
    @State private var initialDeposit = ""
    @State private var targetDate = Date()
    @State private var selectedTab = 2

    let icons = [
        "Vacation", "Car", "Home", "Education",
        "Emergency", "Gadget", "Gift", "Other"
    ]

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Scrollable Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {

                    // MARK: Goal Icon
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Goal Icon")
                            .font(.system(size: 14, weight: .medium))

                        LazyVGrid(
                            columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 4),
                            spacing: 12
                        ) {
                            ForEach(icons, id: \.self) { icon in
                                Text(icon)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(selectedIcon == icon ? .white : .black)
                                    .frame(maxWidth: .infinity, minHeight: 34)
                                    .background(
                                        selectedIcon == icon
                                        ? Color.blue
                                        : Color.gray.opacity(0.1)
                                    )
                                    .cornerRadius(10)
                                    .onTapGesture {
                                        selectedIcon = icon
                                    }
                            }
                        }
                    }
                    .savingsCard()

                    // MARK: Target Amount
                    inputCard(
                        title: "Target Amount",
                        placeholder: "0.00",
                        text: $targetAmount
                    )

                    // MARK: Initial Deposit
                    inputCard(
                        title: "Initial Deposit (Optional)",
                        placeholder: "0.00",
                        text: $initialDeposit
                    )

                    // MARK: Target Date
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Target Date")
                            .font(.system(size: 14, weight: .medium))

                        DatePicker(
                            "mm/dd/yyyy",
                            selection: $targetDate,
                            displayedComponents: .date
                        )
                        .datePickerStyle(.compact)
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(12)
                    }
                    .savingsCard()

                    // MARK: Savings Plan
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Savings Plan")
                            .font(.system(size: 14, weight: .medium))

                        Text("Based on your target amount and date, we recommend:")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)

                        VStack(spacing: 4) {
                            Text("Save")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            Text("₹100")
                                .font(.system(size: 22, weight: .bold))

                            Text("per month to reach your goal")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.06))
                        .cornerRadius(12)
                    }
                    .savingsCard()

                    Spacer(minLength: 120)
                }
                .padding()
            }

            // MARK: Create Goal Button
            Button(action: {
                // Create goal logic
            }) {
                Text("Create Goal")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(Color.blue)
                    .cornerRadius(14)
            }
            .padding(.horizontal)
            .padding(.bottom, 6)

            // MARK: Bottom Tab Bar
            Divider()

            HStack {
                tabItem("house", "Dashboard", 0)
                tabItem("list.bullet", "Transactions", 1)
                tabItem("creditcard", "Budgets", 2)
                tabItem("chart.bar", "Insights", 3)
                tabItem("person", "Profile", 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: Reusable Input Card
    func inputCard(
        title: String,
        placeholder: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14, weight: .medium))

            TextField(placeholder, text: text)
                .keyboardType(.decimalPad)
                .padding()
                .background(Color.gray.opacity(0.08))
                .cornerRadius(12)
        }
        .savingsCard()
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

// MARK: Card Style Modifier
extension View {
    func savingsCard() -> some View {
        self
            .padding()
            .background(Color.white)
            .cornerRadius(16)
    }
}

#Preview {
    CreateSavingsGoalView()
}

