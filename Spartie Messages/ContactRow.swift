//
//  ContactRow.swift
//  Spartie Messages
//
//  Created by Ben Smith on 2/17/26.
//

import SwiftUI

struct ContactRow: View {
    let contact: Contact
    var body: some View {
        HStack {
            contact.profilePicture.resizable().scaledToFit()
                .frame(
                    maxWidth: 100,
                    maxHeight: 100
                ).clipShape(Circle())

            VStack(alignment: .leading) {
                Text(contact.firstName).font(.title2)
                Text(contact.lastName).font(.title3)
            }

            Spacer()

            Image(systemName: "star.fill").resizable()
                .scaledToFit()
                .foregroundStyle(secondaryHighlightColor).frame(
                    maxWidth: 50,
                    maxHeight: 50
                ).opacity(
                    contact.isFavorite ? 1 : 0
                )
        }
    }
}

#Preview("No Photo") {
    ContactRow(contact: Contact(firstName: "Test", lastName: "User"))
}
#Preview("Photo") {
    ContactRow(contact: Contact(profilePicture: Image("JeffProfilePhoto"), firstName: "Test", lastName: "User"))
}
