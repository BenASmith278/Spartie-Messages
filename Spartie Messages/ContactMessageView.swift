//
//  ContactMessageView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 2/17/26.
//

import SwiftUI

struct ContactMessageView: View {
    @Binding var contacts: [Contact]
    @Binding var contact: Contact
    @State var newMessageText = ""

    var body: some View {
        VStack {
            NavigationLink {
                ContactProfileView(
                    contacts: $contacts,
                    contact: $contact,
                    isEditing: true
                )
            } label: {
                ContactRow(contact: contact).padding()
            }.tint(buttonColor)

            MessageListView(messages: $contact.messages)

            Spacer()

            HStack {
                MyTextField("New message", text: $newMessageText)
                Button("", systemImage: "paperplane") {
                    guard !newMessageText.isEmpty else { return }
                    contact.messages.append(Message(message: newMessageText))
                    newMessageText = ""
                }.foregroundStyle(.indigo)
            }.padding()
        }
    }
}

#Preview {
    @Previewable @State var contact = Contact(
        firstName: "Ben",
        lastName: "Smith",
        isFavorite: true,
        messages: [
            Message(message: "Hello?"), Message(message: "Is this thing on?"),
            Message(message: "Are you going to build a cool app?"),
        ]
    )
    @Previewable @State var contacts: [Contact] = [
        Contact(firstName: "Ben", lastName: "Smith")
    ]
    ContactMessageView(contacts: $contacts, contact: $contact)
}
