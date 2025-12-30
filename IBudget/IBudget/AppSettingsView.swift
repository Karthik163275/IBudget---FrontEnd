import SwiftUI

struct AppSettingsView: View {
    
    @State private var selectedTab = 4
    
    // States
    @State private var darkModeEnabled = false
    @State private var pushNotifications = true
    
    @State private var selectedCurrency = "INR - Indian Rupee (₹)"
    @State private var selectedLanguage = "English"
    
    let currencies = [
        "INR - Indian Rupee (₹)",
        "USD - US Dollar ($)",
        "EUR - Euro (€)"
    ]
    
    let languages = [
        "English",
        "Hindi",
        "Tamil",
        "Telugu"
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Title
            Text("App Settings")
                .font(.system(size: 17, weight: .semibold))
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(Color.white)
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // APPEARANCE
                    sectionHeader("APPEARANCE")
                    
                    VStack {
                        HStack {
                            Image(systemName: "moon")
                                .foregroundColor(.gray)
                            
                            Text("Dark Mode")
                                .font(.system(size: 15))
                            
                            Spacer()
                            
                            Toggle("", isOn: $darkModeEnabled)
                                .labelsHidden()
                        }
                        .padding()
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // PREFERENCES
                    sectionHeader("PREFERENCES")
                    
                    VStack(spacing: 0) {
                        
                        // Currency
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "dollarsign")
                                    .foregroundColor(.gray)
                                
                                Text("Currency")
                                    .font(.system(size: 15))
                            }
                            
                            Picker("Currency", selection: $selectedCurrency) {
                                ForEach(currencies, id: \.self) { currency in
                                    Text(currency)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(12)
                        }
                        .padding()
                        
                        Divider()
                        
                        // Language
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Image(systemName: "globe")
                                    .foregroundColor(.gray)
                                
                                Text("Language")
                                    .font(.system(size: 15))
                            }
                            
                            Picker("Language", selection: $selectedLanguage) {
                                ForEach(languages, id: \.self) { language in
                                    Text(language)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .padding()
                            .background(Color.gray.opacity(0.08))
                            .cornerRadius(12)
                        }
                        .padding()
                        
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // NOTIFICATIONS
                    sectionHeader("NOTIFICATIONS")
                    
                    VStack {
                        HStack {
                            Image(systemName: "bell")
                                .foregroundColor(.gray)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Push Notifications")
                                    .font(.system(size: 15))
                                
                                Text("Get alerts for transactions")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            Toggle("", isOn: $pushNotifications)
                                .labelsHidden()
                                .tint(.green)
                        }
                        .padding()
                    }
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // Save Button
                    Button(action: {
                        // Save settings
                    }) {
                        Text("Save Settings")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, minHeight: 52)
                            .background(Color.blue)
                            .cornerRadius(14)
                    }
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
    
    // MARK: Section Header
    func sectionHeader(_ title: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.gray)
            Spacer()
        }
        .padding(.horizontal)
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
    AppSettingsView()
}
