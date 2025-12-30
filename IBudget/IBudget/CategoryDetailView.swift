//
//  CategoryDetailView.swift
//  IBudget
//
//  Created by manokarthik on 22.12.2025.
//


import SwiftUI

struct CategoryDetailView: View {
    
    @State private var selectedTab = 2
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            HStack {
                Spacer()
                
                Text("Food & Dining")
                    .font(.system(size: 17, weight: .semibold))
                
                Spacer()
                
                Image(systemName: "pencil")
                    .foregroundColor(.blue)
            }
            .padding()
            .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    
                    // Summary Card
                    VStack(alignment: .leading, spacing: 12) {
                        
                        HStack {
                            Circle()
                                .fill(Color.white.opacity(0.25))
                                .frame(width: 36, height: 36)
                                .overlay(
                                    Image(systemName: "fork.knife")
                                        .foregroundColor(.white)
                                )
                            
                            Spacer()
                        }
                        
                        Text("Total Spent This Month")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text("₹342.50")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                        
                        HStack {
                            Text("Budget: ₹400.00")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.9))
                            
                            Spacer()
                            
                            Text("85%")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.9))
                        }
                        
                        ProgressView(value: 342.5, total: 400)
                            .accentColor(.white)
                        
                        Text("₹57.50 remaining")
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.9))
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Stats Cards
                    HStack(spacing: 12) {
                        
                        statCard(
                            title: "Average Spend",
                            value: "₹12.45",
                            footer: "↗︎ 2.3%",
                            footerColor: .green
                        )
                        
                        statCard(
                            title: "Transactions",
                            value: "28",
                            footer: "This month",
                            footerColor: .gray
                        )
                    }
                    .padding(.horizontal)
                    
                    // Recent Transactions
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent Transactions")
                            .font(.system(size: 15, weight: .semibold))
                        
                        transactionRow(
                            title: "Whole Foods Market",
                            date: "Today",
                            amount: "-₹84.50"
                        )
                        
                        transactionRow(
                            title: "Starbucks",
                            date: "Yesterday",
                            amount: "-₹5.40"
                        )
                        
                        transactionRow(
                            title: "Uber Eats",
                            date: "Oct 24",
                            amount: "-₹24.15"
                        )
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 120)
                }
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
    
    // MARK: Stat Card
    func statCard(
        title: String,
        value: String,
        footer: String,
        footerColor: Color
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(.gray)
            
            Text(value)
                .font(.system(size: 20, weight: .bold))
            
            Text(footer)
                .font(.system(size: 12))
                .foregroundColor(footerColor)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(14)
    }
    
    // MARK: Transaction Row
    func transactionRow(
        title: String,
        date: String,
        amount: String
    ) -> some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Color.red.opacity(0.15))
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: "arrow.down")
                        .foregroundColor(.red)
                )
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                
                Text(date)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(amount)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.red)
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
    CategoryDetailView()
}
