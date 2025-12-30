import SwiftUI

struct ContactSupportView: View {
    
    @State private var selectedTab = 4
    
    @State private var name = ""
    @State private var email = ""
    @State private var issueType = "Account Issue"
    @State private var message = ""
    
    let issueTypes = [
        "Account Issue",
        "Payment Issue",
        "Subscription",
        "Technical Problem",
        "Other"
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Title
            Text("Help & Support")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    VStack(alignment: .leading, spacing: 20) {
                        
                        Text("Contact Support")
                            .font(.system(size: 16, weight: .semibold))
                        
                        // Name
                        inputField(
                            title: "Name",
                            placeholder: "Your name",
                            text: $name
                        )
                        
                        // Email
                        inputField(
                            title: "Email",
                            placeholder: "Your email address",
                            text: $email
                        )
                        
                        // Issue Type
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Issue Type")
                                .font(.system(size: 14))
                            
                            Picker("Issue Type", selection: $issueType) {
                                ForEach(issueTypes, id: \.self) { type in
                                    Text(type)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(12)
                        }
                        
                        // Message
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Message")
                                .font(.system(size: 14))
                            
                            TextEditor(text: $message)
                                .frame(height: 120)
                                .padding(8)
                                .background(Color.gray.opacity(0.08))
                                .cornerRadius(12)
                                .overlay(
                                    Group {
                                        if message.isEmpty {
                                            Text("Describe your issue in detail")
                                                .foregroundColor(.gray.opacity(0.6))
                                                .padding(.horizontal, 14)
                                                .padding(.vertical, 12)
                                                .allowsHitTesting(false)
                                        }
                                    }
                                )
                        }
                        
                        // Send Button
                        Button(action: {
                            // Send support message
                        }) {
                            Text("Send Message")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, minHeight: 52)
                                .background(Color.blue)
                                .cornerRadius(14)
                        }
                        
                        // Back to Help
                        Button(action: {
                            // Navigate back to Help & Support
                        }) {
                            Text("Back to Help")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.blue)
                                .frame(maxWidth: .infinity)
                        }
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
                tabItem("chart.bar", "Insights", 3)
                tabItem("person.fill", "Profile", 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Input Field
    func inputField(
        title: String,
        placeholder: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 14))
            
            TextField(placeholder, text: text)
                .padding()
                .background(Color.gray.opacity(0.08))
                .cornerRadius(12)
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
    ContactSupportView()
}
