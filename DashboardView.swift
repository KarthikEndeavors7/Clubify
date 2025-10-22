
    import SwiftUI

    struct DashboardView: View {
        var body: some View {
            NavigationView {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        
                      
                        HStack {
                            Image(systemName: "line.horizontal.3")
                                .font(.title2)
                                .foregroundColor(.black)
                            
                            Text("LOGO")
                                .font(.title2.bold())
                                .foregroundColor(.blue)
                            
                            Spacer()
                            
                            Image(systemName: "bell.badge")
                                .font(.title2)
                                .foregroundColor(.black)
                            
                            Circle()
                                .fill(LinearGradient(colors: [.black], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 35, height: 35)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .foregroundColor(.white)
                                )
                        }
                        .padding(.horizontal)
                        .padding(.top, 12)
                        
              
                        Text("Dashboard")
                            .font(.title2.bold())
                            .foregroundColor(.black)
                            .padding(.horizontal)
                        
        
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            DashboardCard(icon: "calendar", title: "Total Events", value: "25", color: Color.blue.opacity(0.2), iconColor: .blue)
                            DashboardCard(icon: "person.3.fill", title: "Total Players", value: "150", color: Color.purple.opacity(0.2), iconColor: .purple)
                            DashboardCard(icon: "sportscourt.fill", title: "Active Squads", value: "8", color: Color.cyan.opacity(0.2), iconColor: .cyan)
                            DashboardCard(icon: "creditcard.fill", title: "Total Revenue", value: "$12,500", color: Color.indigo.opacity(0.2), iconColor: .indigo)
                        }
                        .padding(.horizontal)
                        
                       
                        HStack {
                            Text("Recent Activities")
                                .font(.headline)
                            Spacer()
                            Button("View All") {}
                                .font(.subheadline)
                                .foregroundColor(.blue)
                        }
                        .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            ActivityRow(
                                icon: "calendar.badge.plus",
                                iconColor: .blue,
                                title: "New Event Created",
                                detail: "Sheen Park Squad 1 Vs Richmond Park Squad 1",
                                timeAgo: "2 hours ago"
                            )
                            
                            ActivityRow(
                                icon: "person.badge.plus",
                                iconColor: .purple,
                                title: "New Player Added",
                                detail: "John Smith joined Squad 1",
                                timeAgo: "4 hours ago"
                            )
                            
                            ActivityRow(
                                icon: "checkmark.circle.fill",
                                iconColor: .green,
                                title: "Event Completed",
                                detail: "Training Session at Emirates Stadium",
                                timeAgo: "1 day ago"
                            )
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                    .padding(.bottom, 40)
                }
                .background(Color(.systemGray6))
                .navigationBarHidden(true)
            }
        }
    }


    struct DashboardCard: View {
        var icon: String
        var title: String
        var value: String
        var color: Color
        var iconColor: Color

        var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                ZStack {
                    Circle()
                        .fill(color)
                        .frame(width: 40, height: 40)
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                        .font(.system(size: 18))
                }
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text(value)
                    .font(.title3.bold())
                    .foregroundColor(.black)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: .gray.opacity(0.1), radius: 4, x: 0, y: 2)
        }
    }


    struct ActivityRow: View {
        var icon: String
        var iconColor: Color
        var title: String
        var detail: String
        var timeAgo: String

        var body: some View {
            HStack(alignment: .top, spacing: 12) {
                ZStack {
                    Circle()
                        .fill(iconColor.opacity(0.15))
                        .frame(width: 40, height: 40)
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                        .font(.system(size: 18))
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.subheadline.bold())
                        .foregroundColor(.black)
                    Text(detail)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .lineLimit(1)
                    Text(timeAgo)
                        .font(.caption)
                        .foregroundColor(.gray.opacity(0.7))
                }
                
                Spacer()
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: .gray.opacity(0.1), radius: 3, x: 0, y: 2)
        }
    }


    struct DashboardView_Previews: PreviewProvider {
        static var previews: some View {
            DashboardView()
        }
    }
