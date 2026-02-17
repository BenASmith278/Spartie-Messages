//
//  ContactView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 2/16/26.
//

import SwiftUI

struct Contact: Identifiable {
    let id = UUID()
    var profilePicture: Image = Image(systemName: "person.crop.circle")
    var firstName: String
    var lastName: String
    var isFavorite: Bool = false
    var messages = [Message]()
}

struct ContactProfileView: View {
    @Binding var contacts: [Contact]
    @Binding var contact: Contact
    @Environment(\.dismiss) var dismiss
    var isEditing: Bool

    var body: some View {
        VStack {
            contact.profilePicture.resizable().aspectRatio(contentMode: .fit)
                .clipShape(Circle())
                .disabled(true)

            MyTextField(
                contact.firstName.isEmpty ? "First Name" : contact.firstName,
                text: $contact.firstName
            )
            .textFieldStyle(.roundedBorder).autocorrectionDisabled(true)

            MyTextField(
                contact.lastName.isEmpty ? "Last Name" : contact.lastName,
                text: $contact.lastName
            )
            .textFieldStyle(.roundedBorder).autocorrectionDisabled(true)

            Toggle("Favorite", isOn: $contact.isFavorite).tint(buttonColor)

            Spacer()

            if !isEditing {
                Button("Create Contact") {
                    guard
                        !contact.firstName.isEmpty || !contact.lastName.isEmpty
                    else { return }

                    print(contact)
                    contacts.append(contact)
                    contact.firstName = ""
                    contact.lastName = ""
                    contact.isFavorite = false
                    dismiss()
                    print(contact)
                    print(contacts)
                }.buttonStyle(.glassProminent).tint(buttonColor)
            }
        }.padding()
    }
}

#Preview("Editing") {
    @Previewable @State var contact = Contact(
        profilePicture: Image("BenProfilePhoto"),
        firstName: "Ben",
        lastName: "Smith",
        isFavorite: true
    )
    @Previewable @State var contacts: [Contact] = [
        Contact(firstName: "Ben", lastName: "Smith")
    ]
    ContactProfileView(contacts: $contacts, contact: $contact, isEditing: true)
}

#Preview("Creating") {
    @Previewable @State var contact = Contact(firstName: "", lastName: "")
    @Previewable @State var contacts: [Contact] = [
        Contact(firstName: "Ben", lastName: "Smith")
    ]
    ContactProfileView(contacts: $contacts, contact: $contact, isEditing: false)
}
