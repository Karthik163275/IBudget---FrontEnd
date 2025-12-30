//
//  InsightsView.swift
//  IBudget
//
//  Created by manokarthik on 23.12.2025.
//


import SwiftUI

struct InsightsView: View {
    
    @State private var selectedTab = 3
    @State private var selectedRange: TimeRange = .year
    
    enum TimeRange {
        case week, month, year
    }
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Title
            Text("Insights")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // AI Financial Insights Card
                    HStack {
                        HStack(spacing: 12) {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 36, height: 36)
                                .overlay(
                                    Image(systemName: "sparkles")
                                        .foregroundColor(.white)
                                )
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("AI Financial Insights")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                                
                                Text("Get personalized recommendations")
                                    .font(.system(size: 13))
                                    .foregroundColor(.white.opacity(0.9))
                            }
                        }
                        
                        Spacer()
                        
                        Image(systemName: "arrow.right")
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.purple, Color.blue]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Time Range Selector
                    HStack(spacing: 8) {
                        rangeButton("Week", .week)
                        rangeButton("Month", .month)
                        rangeButton("Year", .year)
                    }
                    .padding(6)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    // Monthly Spending Chart
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Monthly Spending")
                            .font(.system(size: 15, weight: .semibold))
                        
                        HStack(alignment: .bottom, spacing: 12) {
                            spendingBar("Jan", 120)
                            spendingBar("Feb", 150)
                            spendingBar("Mar", 100)
                            spendingBar("Apr", 180)
                            spendingBar("May", 90)
                            spendingBar("Jun", 200, isHighest: true)
                        }
                        .frame(maxWidth: .infinity)
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Highest")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                
                                Text("₹2,450 in June")
                                    .font(.system(size: 14, weight: .medium))
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 4) {
                                Text("Lowest")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                
                                Text("₹1,200 in May")
                                    .font(.system(size: 14, weight: .medium))
                            }
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Spending by Category (placeholder like screenshot)
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Spending by Category")
                            .font(.system(size: 15, weight: .semibold))
                        
                        ZStack {
                            Circle()
                                .stroke(Color.red, lineWidth: 14)
                                .frame(width: 140, height: 140)
                            
                            Circle()
                                .stroke(Color.blue, lineWidth: 14)
                                .frame(width: 110, height: 110)
                            
                            Circle()
                                .stroke(Color.green, lineWidth: 14)
                                .frame(width: 80, height: 80)
                        }
                        .frame(maxWidth: .infinity)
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
                tabItem("chart.pie", "Insights", 3)
                tabItem("person.fill", "Profile", 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Range Button
    func rangeButton(_ title: String, _ range: TimeRange) -> some View {
        Button(action: {
            selectedRange = range
        }) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(selectedRange == range ? .white : .black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(selectedRange == range ? Color.blue : Color.clear)
                .cornerRadius(10)
        }
    }
    
    // MARK: Spending Bar
    func spendingBar(_ label: String, _ height: CGFloat, isHighest: Bool = false) -> some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 6)
                .fill(isHighest ? Color.red : Color.blue)
                .frame(width: 36, height: height)
            
            Text(label)
                .font(.system(size: 12))
                .foregroundColor(.gray)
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
    InsightsView()
}
