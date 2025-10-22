
import SwiftUI

struct Club: Identifiable {
    let id = UUID()
    let name: String
    let email: String
    let phone: String
    let description: String
    let membersCount: Int
}

struct NotificationsView: View {
    var body: some View {
        VStack {
            Text("Notifications")
                .font(.title.bold())
                .padding()
            Spacer()
        }
        .navigationTitle("Notifications")
    }
}

struct ProfileView: View {
    var body: some View {
        VStack {
            Text("Profile")
                .font(.title.bold())
                .padding()
            Spacer()
        }
        .navigationTitle("Profile")
    }
}

struct ClubsView: View {
    @State private var searchText = ""
    @State private var expandedClubID: UUID? = nil
    @State private var selectedTab = "Clubs"

   
    let clubs = [
        Club(name: "SugumarClub",
             email: "sugumar94@yopmail.com",
             phone: "+442067879878",
             description: "A premier sports club offering multi-discipline training and tournaments throughout the year.",
             membersCount: 54),
        Club(name: "A.F.C. Dunstable",
             email: "dunstable@yopmail.com",
             phone: "9080502030",
             description: "Local football club known for its youth development and strong community engagement.",
             membersCount: 45),
        Club(name: "RedBull Sports World",
             email: "redbullclubs@yopmail.com",
             phone: "8974563210",
             description: "High-energy sports organization with facilities for football, basketball, and adventure events.",
             membersCount: 60),
        Club(name: "Manchester City",
             email: "manchestercity@yopmail.com",
             phone: "9876543210",
             description: "Professional-style football academy offering elite training and international tournaments.",
             membersCount: 71),
        Club(name: "Manchester",
             email: "manchester456@yopmail.com",
             phone: "9080502030",
             description: "Multi-sport recreational club promoting fitness, teamwork, and friendly local competitions.",
             membersCount: 52),
        Club(name: "Club3",
             email: "test46@yopmail.com",
             phone: "+1234567990",
             description: "Sports and fitness center with modern amenities and flexible membership programs.",
             membersCount: 38),
        Club(name: "Club4",
             email: "test45@yopmail.com",
             phone: "+1234567990",
             description: "Indoor training club for racquet and court-based sports, open year-round.",
             membersCount: 40)
    ]

    var filteredClubs: [Club] {
        if searchText.isEmpty { return clubs }
        else {
            return clubs.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.email.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(gradient: Gradient(colors: [Color(.systemGray6), Color.white]),
                               startPoint: .topLeading,
                               endPoint: .bottomTrailing)
                    .ignoresSafeArea()

                VStack(spacing: 16) {

                   
                    HStack {
                        Text("LOGO")
                            .font(.title3.bold())
                            .foregroundColor(.blue)

                        Spacer()

                        HStack(spacing: 16) {
                            NavigationLink(destination: NotificationsView()) {
                                Image(systemName: "bell.badge")
                                    .font(.system(size: 20, weight: .medium))
                                    .foregroundColor(.black)
                            }

                            NavigationLink(destination: ProfileView()) {
                                Image(systemName: "person.crop.circle.fill")
                                    .font(.system(size: 22, weight: .medium))
                                    .foregroundColor(.black)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)

                    // Menu tabs
                    HStack(spacing: 30) {
                        NavigationLink(destination: DashboardView()) {
                            menuButton(title: "Dashboard", icon: "square.grid.2x2.fill")
                        }
                        menuButton(title: "Clubs", icon: "building.2.fill", isSelected: true)
                        menuButton(title: "Payments", icon: "creditcard.fill")
                        menuButton(title: "Settings", icon: "gearshape.fill")
                    }
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.3))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal, 16)

              
                    HStack(spacing: 10) {
                        Text("Clubs")
                            .font(.title2.bold())

                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(.gray)
                            TextField("Search clubs...", text: $searchText)
                                .textFieldStyle(PlainTextFieldStyle())
                        }
                        .padding(10)
                        .background(Color(.systemGray5))
                        .cornerRadius(10)
                        .frame(maxWidth: .infinity)

                        NavigationLink(destination: AddClubView()) {
                            Label("Add Club", systemImage: "plus")
                                .font(.subheadline.bold())
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 8)
                                .background(Color.blue)
                                .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)

         
                    ScrollView(showsIndicators: false) {
                        LazyVStack(spacing: 18) {
                            ForEach(filteredClubs) { club in
                                VStack(alignment: .leading, spacing: 10) {
                                    HStack {
                                        Text(club.name)
                                            .font(.headline)
                                            .foregroundColor(.primary)
                                        Spacer()
                                        Image(systemName: expandedClubID == club.id ? "chevron.up.circle.fill" : "chevron.down.circle.fill")
                                            .foregroundColor(.blue)
                                            .imageScale(.large)
                                            .onTapGesture {
                                                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                                    expandedClubID = expandedClubID == club.id ? nil : club.id
                                                }
                                            }
                                    }

                                    if expandedClubID == club.id {
                                        VStack(alignment: .leading, spacing: 8) {
                                            Divider().padding(.vertical, 4)

                                            HStack(spacing: 10) {
                                                Image(systemName: "envelope.fill")
                                                    .foregroundColor(.black)
                                                Text(club.email)
                                                    .font(.subheadline)
                                            }

                                            HStack(spacing: 10) {
                                                Image(systemName: "phone.fill")
                                                    .foregroundColor(.black)
                                                Text(club.phone)
                                                    .font(.subheadline)
                                            }

                                            HStack(spacing: 10) {
                                                Image(systemName: "person.3.fill")
                                                    .foregroundColor(.black)
                                                Text("Members: \(club.membersCount)")
                                                    .font(.subheadline)
                                            }

                                            HStack(alignment: .top, spacing: 10) {
                                                Image(systemName: "info.circle.fill")
                                                    .foregroundColor(.gray.opacity(0.5))
                                                Text(club.description)
                                                    .font(.footnote)
                                                    .foregroundColor(.secondary)
                                            }

                                            HStack(spacing: 18) {
                                                Button(action: {}) {
                                                    Image(systemName: "eye.fill")
                                                        .padding(8)
                                                        .background(Color.black.opacity(0.1))
                                                        .cornerRadius(8)
                                                        .foregroundColor(.black)
                                                }

                                                Button(action: {}) {
                                                    Image(systemName: "pencil")
                                                        .padding(8)
                                                        .background(Color.black.opacity(0.1))
                                                        .cornerRadius(8)
                                                        .foregroundColor(.black)
                                                }

                                                Button(action: {}) {
                                                    Image(systemName: "trash.fill")
                                                        .padding(8)
                                                        .background(Color.black.opacity(0.1))
                                                        .cornerRadius(8)
                                                        .foregroundColor(.black)
                                                }

                                                Spacer()

                                                Button(action: {}) {
                                                    Text("Login")
                                                        .font(.caption.bold())
                                                        .foregroundColor(.white)
                                                        .padding(.horizontal, 12)
                                                        .padding(.vertical, 6)
                                                        .background(Color.blue)
                                                        .cornerRadius(6)
                                                }
                                            }
                                            .padding(.top, 6)
                                        }
                                        .padding(.top, 6)
                                        .transition(.opacity.combined(with: .move(edge: .top)))
                                    }
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(16)
                                .shadow(color: .gray.opacity(0.25), radius: 4, x: 0, y: 2)
                                .animation(.easeInOut(duration: 0.3), value: expandedClubID)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 20)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }

    func menuButton(title: String, icon: String, isSelected: Bool = false) -> some View {
        VStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(isSelected ? .blue : .black)

            Text(title)
                .font(.footnote.bold())
                .foregroundColor(isSelected ? .blue : .black.opacity(0.8))
        }
        .padding(.horizontal, 4)
    }
}


