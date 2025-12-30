//
//  CreateBudgetView.swift
//  IBudget
//
//  Created by manokarthik on 23.12.2025.
//


import SwiftUI

struct CreateBudgetView: View {

    @State private var selectedCategory = "Food & Dining"
    @State private var budgetAmount = ""
    @State private var selectedTab = 2

    let categories = [
        "Food & Dining", "Transportation",
        "Entertainment", "Shopping",
        "Bills & Utilities", "Health",
        "Travel", "Education",
        "Other"
    ]

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Title
            Text("Create Budget")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)

            // MARK: Scroll Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {

                    // MARK: Budget Category
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Budget Category")
                            .font(.system(size: 14, weight: .medium))

                        LazyVGrid(
                            columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2),
                            spacing: 12
                        ) {
                            ForEach(categories, id: \.self) { category in
                                Text(category)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(
                                        selectedCategory == category ? .white : .black
                                    )
                                    .frame(maxWidth: .infinity, minHeight: 36)
                                    .background(
                                        selectedCategory == category
                                        ? Color.blue
                                        : Color.gray.opacity(0.1)
                                    )
                                    .cornerRadius(10)
                                    .onTapGesture {
                                        selectedCategory = category
                                    }
                            }
                        }
                    }
                    .asCard()

                    // MARK: Budget Amount
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Budget Amount")
                            .font(.system(size: 14, weight: .medium))

                        TextField("0.00", text: $budgetAmount)
                            .keyboardType(.decimalPad)
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(12)

                        Text("Set a monthly spending limit for this category")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)

                        HStack {
                            Text("Recommended budget:")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)

                            Spacer()

                            Text("₹500")
                                .font(.system(size: 13, weight: .semibold))
                        }
                    }
                    .asCard()

                    Spacer(minLength: 120)
                }
                .padding()
            }

            // MARK: Create Budget Button
            Button(action: {
                // Create budget logic
            }) {
                Text("Create Budget")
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

// MARK: Card Modifier
extension View {
    func asCard() -> some View {
        self
            .padding()
            .background(Color.white)
            .cornerRadius(16)
    }
}

#Preview {
    CreateBudgetView()
}

