import SwiftUI

struct PersonalInformationView: View {
    
    @State private var fullName = "John Doe"
    @State private var email = "john.doe@example.com"
    @State private var phone = "(123) 456-7890"
    @State private var currency = "INR - Indian Rupee (₹)"
    @State private var selectedTab = 4
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Top Title
            Text("Personal Information")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Profile Avatar
                    ZStack {
                        Circle()
                            .fill(Color.blue.opacity(0.12))
                            .frame(width: 120, height: 120)
                        
                        Image(systemName: "person")
                            .font(.system(size: 42))
                            .foregroundColor(.gray)
                        
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 36, height: 36)
                            .overlay(
                                Image(systemName: "camera")
                                    .font(.system(size: 14))
                                    .foregroundColor(.white)
                            )
                            .offset(x: 38, y: 38)
                    }
                    .padding(.top, 10)
                    
                    // Personal Details Card
                    VStack(spacing: 16) {
                        inputField(title: "Full Name", text: $fullName)
                        inputField(title: "Email", text: $email)
                        inputField(title: "Phone Number", text: $phone)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Currency Card (INR)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Currency")
                            .font(.system(size: 14, weight: .medium))
                        
                        HStack {
                            Text(currency)
                                .foregroundColor(.black)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.down")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color.gray.opacity(0.08))
                        .cornerRadius(10)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 100)
                }
            }
            
            // MARK: Save Changes Button
            Button(action: {
                // Save changes action
            }) {
                Text("Save Changes")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal)
            }
            .padding(.bottom, 6)
            
            // MARK: Bottom Tab Bar
            HStack {
                tabItem(icon: "house", title: "Dashboard", index: 0)
                tabItem(icon: "list.bullet", title: "Transactions", index: 1)
                tabItem(icon: "creditcard", title: "Budgets", index: 2)
                tabItem(icon: "chart.bar", title: "Insights", index: 3)
                tabItem(icon: "person.fill", title: "Profile", index: 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Input Field
    func inputField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
            
            TextField("", text: text)
                .padding()
                .background(Color.gray.opacity(0.08))
                .cornerRadius(10)
        }
    }
    
    // MARK: Bottom Tab Item
    func tabItem(icon: String, title: String, index: Int) -> some View {
        Button {
            selectedTab = index
        } label: {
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
}

#Preview {
    PersonalInformationView()
}
