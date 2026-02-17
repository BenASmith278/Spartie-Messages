//
//  HomeView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 2/16/26.
//

import SwiftUI

struct MainView: View {
    @State var contact = Contact(firstName: "", lastName: "")
    @State var contacts = [
        Contact(
            firstName: "Selene",
            lastName: "Lee",
            isFavorite: true,
            messages: [
                Message(message: "Hello?"),
                Message(message: "Is this thing on?"),
                Message(message: "Are you going to build a cool app?"),
            ]
        ),
        Contact(
            profilePicture: Image("BenProfilePhoto"),
            firstName: "Ben",
            lastName: "Smith",
            isFavorite: true,
            messages: [
                Message(message: "LGTM")
            ]
        ),
        Contact(
            profilePicture: Image("JeffProfilePhoto"),
            firstName: "Jeff",
            lastName: "Romig",
            isFavorite: false,
            messages: [
                Message(message: "My name Jeff")
            ]
        ),
    ]
    @State var isCreatingContact = false

    var body: some View {
        VStack {
            List {
                ForEach($contacts) { $currentContact in
                    NavigationLink {
                        ContactMessageView(
                            contacts: $contacts,
                            contact: $currentContact
                        )
                    } label: {
                        ContactRow(contact: currentContact)
                    }
                }
            }
            .listStyle(.inset)
            .toolbar {
                ToolbarItem {
                    HStack {
                        Text("Contacts").font(.largeTitle)

                        Spacer()

                        Button(action: {
                            isCreatingContact.toggle()
                        }) {
                            Image(
                                systemName: "person.crop.circle.badge.plus"
                            )
                            .resizable().scaledToFit().frame(
                                width: 40,
                                height: 40
                            )
                            .foregroundStyle(buttonColor)
                        }
                    }
                }
            }

            Spacer()
        }
        .sheet(isPresented: $isCreatingContact) {
            ContactProfileView(
                contacts: $contacts,
                contact: $contact,
                isEditing: false
            )
        }

        Spacer()
    }
}

#Preview {
    MainView()
}
