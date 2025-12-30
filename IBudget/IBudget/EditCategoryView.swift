import SwiftUI

struct EditCategoryView: View {
    
    @State private var categoryName = "Food & Dining"
    @State private var budgetLimit = "400"
    @State private var selectedTab = 2
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Title
            Text("Edit Category")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Category Card
                    VStack(spacing: 12) {
                        Circle()
                            .fill(Color.orange)
                            .frame(width: 64, height: 64)
                            .overlay(
                                Image(systemName: "fork.knife")
                                    .font(.system(size: 28))
                                    .foregroundColor(.white)
                            )
                        
                        Text("Food & Dining")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, minHeight: 150)
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Category Name
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Category Name")
                            .font(.system(size: 14, weight: .medium))
                        
                        TextField("Category Name", text: $categoryName)
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    // Monthly Budget Limit
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Monthly Budget Limit")
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack {
                            Text("₹")
                                .foregroundColor(.gray)
                            
                            TextField("0", text: $budgetLimit)
                                .keyboardType(.numberPad)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 80)
                }
            }
            
            // MARK: Action Buttons
            VStack(spacing: 12) {
                
                Button(action: {
                    // Save changes
                }) {
                    Text("Save Changes")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .background(Color.blue)
                        .cornerRadius(14)
                }
                
                Button(action: {
                    // Delete category
                }) {
                    Text("Delete Category")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .background(Color.red)
                        .cornerRadius(14)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 6)
            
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
    EditCategoryView()
}
