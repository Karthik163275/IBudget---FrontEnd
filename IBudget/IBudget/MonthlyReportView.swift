//
//  MonthlyReportView.swift
//  IBudget
//
//  Created by manokarthik on 23.12.2025.
//


import SwiftUI

struct MonthlyReportView: View {
    
    @State private var selectedTab = 3
    @State private var selectedMonth = "October 2023"
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Bar
            HStack {
                Spacer()
                
                Text("Monthly Report")
                    .font(.system(size: 17, weight: .semibold))
                
                Spacer()
                
                Button(action: {
                    // Download report
                }) {
                    Image(systemName: "arrow.down.to.line")
                        .font(.system(size: 18))
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Month Picker
                    HStack {
                        Spacer()
                        
                        HStack(spacing: 8) {
                            Text(selectedMonth)
                                .font(.system(size: 14, weight: .medium))
                            
                            Image(systemName: "chevron.down")
                                .font(.system(size: 12))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .cornerRadius(12)
                        
                        Spacer()
                    }
                    
                    // Income & Expense Cards
                    HStack(spacing: 16) {
                        
                        summaryCard(
                            title: "Income",
                            amount: "₹4,250",
                            color: .green
                        )
                        
                        summaryCard(
                            title: "Expense",
                            amount: "₹2,140",
                            color: .red
                        )
                    }
                    .padding(.horizontal)
                    
                    // Spending Trend
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Spending Trend")
                            .font(.system(size: 15, weight: .semibold))
                        
                        // Chart Placeholder
                        HStack(alignment: .bottom, spacing: 10) {
                            ForEach([1,5,10,15,20,25,30], id: \.self) { day in
                                VStack(spacing: 6) {
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.blue.opacity(0.2))
                                        .frame(width: 24, height: CGFloat(day) * 2)
                                    
                                    Text("\(day)")
                                        .font(.system(size: 11))
                                        .foregroundColor(.gray)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 20)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Top Categories
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Top Categories")
                            .font(.system(size: 15, weight: .semibold))
                        
                        categoryProgress(
                            title: "Housing",
                            amount: "₹1,200",
                            progress: 0.75,
                            color: .purple
                        )
                        
                        categoryProgress(
                            title: "Food",
                            amount: "₹450",
                            progress: 0.45,
                            color: .orange
                        )
                        
                        categoryProgress(
                            title: "Transport",
                            amount: "₹200",
                            progress: 0.25,
                            color: .blue
                        )
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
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
    
    // MARK: Summary Card
    func summaryCard(title: String, amount: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(color)
            
            Text(amount)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(color)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(16)
    }
    
    // MARK: Category Progress
    func categoryProgress(
        title: String,
        amount: String,
        progress: CGFloat,
        color: Color
    ) -> some View {
        VStack(spacing: 6) {
            HStack {
                Text(title)
                    .font(.system(size: 14))
                
                Spacer()
                
                Text(amount)
                    .font(.system(size: 14, weight: .medium))
            }
            
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(color)
                        .frame(width: geo.size.width * progress, height: 8)
                }
            }
            .frame(height: 8)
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
    MonthlyReportView()
}
