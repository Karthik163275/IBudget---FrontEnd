import SwiftUI

struct ProfileView: View {
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Scrollable Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // Title
                    Text("Profile")
                        .font(.system(size: 17, weight: .semibold))
                        .padding(.top, 12)
                    
                    // User Info Card
                    HStack(spacing: 16) {
                        Circle()
                            .fill(Color.blue.opacity(0.15))
                            .frame(width: 56, height: 56)
                            .overlay(
                                Image(systemName: "person")
                                    .font(.system(size: 24))
                                    .foregroundColor(.blue)
                            )
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Mano Karthikreddy")
                                .font(.system(size: 16, weight: .semibold))
                            
                            Text("mano.reddy@example.com")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // FINANCIAL MANAGEMENT
                    sectionTitle("FINANCIAL MANAGEMENT")
                    
                    VStack(spacing: 0) {
                        profileRow(icon: "wallet.pass", title: "Accounts & Wallets")
                        Divider()
                        profileRow(icon: "tag", title: "Categories")
                        Divider()
                        profileRow(icon: "arrow.triangle.2.circlepath", title: "Recurring Transactions")
                        Divider()
                        profileRow(icon: "doc.text", title: "Reports")
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // SETTINGS
                    sectionTitle("SETTINGS")
                    
                    VStack(spacing: 0) {
                        profileRow(icon: "person", title: "Account Settings")
                        Divider()
                        profileRow(icon: "bell", title: "Notifications")
                        Divider()
                        profileRow(icon: "shield", title: "Security")
                        Divider()
                        profileRow(icon: "gearshape", title: "App Settings")
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // OTHER OPTIONS
                    VStack(spacing: 0) {
                        profileRow(
                            icon: "star",
                            title: "Premium Features",
                            titleColor: .blue,
                            iconColor: .blue
                        )
                        Divider()
                        profileRow(icon: "questionmark.circle", title: "Help & Support")
                        Divider()
                        profileRow(
                            icon: "arrow.right.square",
                            title: "Log Out",
                            titleColor: .red,
                            iconColor: .red
                        )
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // App Version
                    Text("Smart Finance v1.0")
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                        .padding(.top, 10)
                    
                    // Extra space so last items scroll above separate tab bar
                    Spacer(minLength: 120)
                }
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarBackButtonHidden(true)
    }
    
    // MARK: Section Title
    func sectionTitle(_ text: String) -> some View {
        HStack {
            Text(text)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.gray)
            Spacer()
        }
        .padding(.horizontal)
    }
    
    // MARK: Profile Row
    func profileRow(
        icon: String,
        title: String,
        titleColor: Color = .black,
        iconColor: Color = .gray
    ) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .frame(width: 24)
            
            Text(title)
                .font(.system(size: 15))
                .foregroundColor(titleColor)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
    }
}


