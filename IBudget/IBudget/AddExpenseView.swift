import SwiftUI

struct AddExpenseView: View {
    
    @State private var amount: String = "0.00"
    @State private var selectedCategory: String = "Food"
    @State private var selectedDate: String = "mm/dd/yyyy"
    @State private var note: String = ""
    
    let categories = [
        "Food", "Transport", "Shopping",
        "Bills", "Entertainment", "Health",
        "Travel", "Education", "Other"
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Main Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Title
                    Text("Add Expense")
                        .font(.system(size: 17, weight: .semibold))
                        .padding(.top, 12)
                    
                    // Expense Amount Card
                    VStack(spacing: 8) {
                        Text("Expense Amount")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.8))
                        
                        Text("₹ \(amount)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
                    .background(Color.red)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Expense Category Card
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Expense Category")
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
                                            ? Color.red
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
                    
                    // Date Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Date")
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack {
                            Text(selectedDate)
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
                    
                    // Note Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Note (Optional)")
                            .font(.system(size: 14, weight: .medium))
                        
                        TextField("Add a note", text: $note)
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(10)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 90)
                }
            }
            
            // MARK: Add Expense Button
            Button(action: {
                // Add expense action
            }) {
                Text("Add Expense")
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
    AddExpenseView()
}
