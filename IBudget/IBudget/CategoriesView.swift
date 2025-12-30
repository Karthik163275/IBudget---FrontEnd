//
//  CategoriesView.swift
//  IBudget
//
//  Created by manokarthik on 22.12.2025.
//


import SwiftUI

struct CategoriesView: View {
    
    @State private var selectedTab = 2
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            HStack {
                Spacer()
                
                Text("Categories")
                    .font(.system(size: 17, weight: .semibold))
                
                Spacer()
                
                Button(action: {
                    // Navigate to Add Category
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
                VStack(spacing: 14) {
                    
                    categoryRow(
                        icon: "bag",
                        iconColor: .blue,
                        title: "Shopping",
                        budget: "₹500"
                    )
                    
                    categoryRow(
                        icon: "fork.knife",
                        iconColor: .orange,
                        title: "Food & Dining",
                        budget: "₹400"
                    )
                    
                    categoryRow(
                        icon: "car",
                        iconColor: .green,
                        title: "Transport",
                        budget: "₹200"
                    )
                    
                    categoryRow(
                        icon: "house",
                        iconColor: .purple,
                        title: "Housing",
                        budget: "₹1200"
                    )
                    
                    categoryRow(
                        icon: "bolt",
                        iconColor: .yellow,
                        title: "Utilities",
                        budget: "₹150"
                    )
                    
                    categoryRow(
                        icon: "cup.and.saucer",
                        iconColor: .pink,
                        title: "Entertainment",
                        budget: "₹100"
                    )
                    
                    Spacer(minLength: 120)
                }
                .padding(.horizontal)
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
    
    // MARK: Category Row
    func categoryRow(
        icon: String,
        iconColor: Color,
        title: String,
        budget: String
    ) -> some View {
        HStack(spacing: 14) {
            
            Circle()
                .fill(iconColor.opacity(0.15))
                .frame(width: 44, height: 44)
                .overlay(
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                
                Text("Budget: \(budget)")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(14)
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
    CategoriesView()
}
