

import SwiftUI

struct AddClubView: View {
    @Environment(\.presentationMode) var presentationMode

    @State private var clubName = ""
    @State private var clubEmail = ""
    @State private var clubPhone = ""
    @State private var clubAddress = ""
    @State private var city = ""
    @State private var state = ""
    @State private var zipCode = ""

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
          
                    Text("Add a New Club")
                        .font(.largeTitle.bold())
                        .foregroundColor(.primary)
                    
                    Text("Fill in the details below to onboard a new club.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.bottom, 10)
                 
                    Group {
                        AddClubField(title: "Club Name", placeholder: "Enter club name", text: $clubName, icon: "building.2.crop.circle")
                        AddClubField(title: "Club Email", placeholder: "Enter club email", text: $clubEmail, icon: "envelope.fill", keyboardType: .emailAddress)
                        AddClubField(title: "Club Phone", placeholder: "Enter club phone", text: $clubPhone, icon: "phone.fill", keyboardType: .phonePad)
                        AddClubField(title: "Club Address", placeholder: "Enter club address", text: $clubAddress, icon: "mappin.and.ellipse")
                        AddClubField(title: "City", placeholder: "Enter club city", text: $city, icon: "building.columns")
                        AddClubField(title: "State / Province", placeholder: "Enter club state", text: $state, icon: "map")
                        AddClubField(title: "Zip / Postal Code", placeholder: "Enter zip code", text: $zipCode, icon: "mail.and.text.magnifyingglass", keyboardType: .numberPad)
                    }
                    
                    
                    VStack(spacing: 12) {
                        Button(action: {
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("Cancel")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.systemGray5))
                                .cornerRadius(12)
                                .foregroundColor(.black)
                        }
                        
                        Button(action: {
                          
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            Text("Add a New Club")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(12)
                                .foregroundColor(.white)
                        }
                    }
                    .padding(.top, 10)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct AddClubField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var icon: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .foregroundColor(.gray)
                    .frame(width: 20)
                TextField(placeholder, text: $text)
                    .keyboardType(keyboardType)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(10)
            .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
        }
    }
}

