import SwiftUI

struct AddIncomeView: View {
    
    @State private var amount: String = "0.00"
    @State private var selectedCategory: String = "Salary"
    @State private var note: String = ""
    
    let categories = [
        "Salary", "Freelance", "Investments",
        "Gifts", "Refunds", "Other"
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Title (NO BLUE LINE)
            Text("Add Income")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Income Amount Card
                    VStack(spacing: 8) {
                        Text("Income Amount")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.85))
                        
                        Text("₹ \(amount)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
                    .background(Color.green)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    .padding(.top, 16)
                    
                    // Income Category
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Income Category")
                            .font(.system(size: 16, weight: .semibold))
                        
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ],
                            spacing: 12
                        ) {
                            ForEach(categories, id: \.self) { category in
                                Button {
                                    selectedCategory = category
                                } label: {
                                    Text(category)
                                        .font(.system(size: 14))
                                        .foregroundColor(
                                            selectedCategory == category ? .white : .black
                                        )
                                        .frame(maxWidth: .infinity, minHeight: 36)
                                        .background(
                                            selectedCategory == category
                                            ? Color.green
                                            : Color.gray.opacity(0.1)
                                        )
                                        .cornerRadius(10)
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Date
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Date")
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack {
                            Text("mm/dd/yyyy")
                                .foregroundColor(.gray)
                            
                            Spacer()
                            
                            Image(systemName: "calendar")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    // Note
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Note (Optional)")
                            .font(.system(size: 14, weight: .medium))
                        
                        TextField("Add a note", text: $note)
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 80)
                }
            }
            
            // MARK: Add Income Button
            Button(action: {
                // Add income action
            }) {
                Text("Add Income")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal)
            }
            .padding(.bottom, 12)
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    AddIncomeView()
}
