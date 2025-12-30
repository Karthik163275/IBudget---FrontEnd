import SwiftUI

struct AIAssistantView: View {
    
    @State private var message: String = ""
    @State private var selectedTab = 3
    
    var body: some View {
        VStack(spacing: 0) {
            
            // MARK: Content
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    
                    // Top Bar
                    HStack {
                        Spacer()
                        
                        Text("AI Assistant")
                            .font(.system(size: 17, weight: .semibold))
                        
                        Spacer()
                        
                        Image(systemName: "arrow.clockwise")
                            .foregroundColor(.blue)
                    }
                    .padding(.top, 12)
                    .padding(.horizontal)
                    
                    // Assistant Intro Card
                    HStack(alignment: .top, spacing: 12) {
                        Circle()
                            .fill(Color.blue.opacity(0.15))
                            .frame(width: 44, height: 44)
                            .overlay(
                                Image(systemName: "robot")
                                    .foregroundColor(.blue)
                            )
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Hello, Alex! 👋")
                                .font(.system(size: 16, weight: .semibold))
                            
                            Text("I've analyzed your spending this month. You're on track with your ")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                            + Text("Savings Goal")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.blue)
                            + Text(", but dining expenses are up 15%.")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                            
                            HStack(spacing: 10) {
                                chip(text: "Analyze Dining 🍔", color: .blue)
                                chip(text: "Forecast Savings 📈", color: .green)
                            }
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    // User Message Bubble
                    HStack {
                        Spacer()
                        
                        Text("How much can I spend this weekend if I want to hit my savings goal?")
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(14)
                            .frame(maxWidth: 260)
                    }
                    .padding(.horizontal)
                    
                    // Assistant Reply Card
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 6) {
                            Image(systemName: "robot")
                                .foregroundColor(.blue)
                            
                            Text("Assistant")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.gray)
                        }
                        
                        Text("To stay on track for your ")
                            .font(.system(size: 14))
                        + Text("₹50,000 goal")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.blue)
                        + Text(", your safe spending limit for this weekend is ")
                            .font(.system(size: 14))
                        + Text("₹4,200.")
                            .font(.system(size: 14, weight: .bold))
                        
                        VStack(spacing: 8) {
                            HStack {
                                Text("Current")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                
                                Spacer()
                                
                                Text("Limit")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                            
                            ProgressView(value: 2800, total: 7000)
                                .accentColor(.green)
                            
                            HStack {
                                Text("₹2,800 spent")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                
                                Spacer()
                                
                                Text("₹7,000 total")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal)
                    
                    Spacer(minLength: 80)
                }
            }
            
            // MARK: Input Bar
            HStack(spacing: 12) {
                Image(systemName: "plus.circle")
                    .font(.system(size: 20))
                    .foregroundColor(.gray)
                
                TextField("Ask about your finances...", text: $message)
                    .font(.system(size: 14))
                
                Button(action: {}) {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 36, height: 36)
                        .overlay(
                            Image(systemName: "arrow.up")
                                .foregroundColor(.white)
                        )
                }
            }
            .padding()
            .background(Color.white)
            
            // MARK: Bottom Tab Bar (CONSISTENT)
            HStack {
                tabItem(icon: "house", title: "Dashboard", index: 0)
                tabItem(icon: "list.bullet", title: "Transactions", index: 1)
                tabItem(icon: "creditcard", title: "Budgets", index: 2)
                tabItem(icon: "robot", title: "Assistant", index: 3)
                tabItem(icon: "person", title: "Profile", index: 4)
            }
            .padding(.vertical, 8)
            .background(Color.white)
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: -2)
        }
        .background(Color(.systemGroupedBackground))
    }
    
    // MARK: Chip
    func chip(text: String, color: Color) -> some View {
        Text(text)
            .font(.system(size: 12, weight: .medium))
            .foregroundColor(color)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(color.opacity(0.12))
            .cornerRadius(20)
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
    AIAssistantView()
}
