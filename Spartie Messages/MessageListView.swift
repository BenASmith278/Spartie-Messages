//
//  MessageListView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 2/16/26.
//

import SwiftUI

struct MessageListView: View {
    @Binding var messages: [Message]

    var body: some View {
        List(messages) { message in
            MessageView(message: message).listRowSeparator(.hidden)
        }.listStyle(.plain)
    }
}

#Preview {
    @Previewable @State var messages = [
        Message(message: "Hello?"), Message(message: "Is this thing on?"),
        Message(message: "Are you going to build a cool app?"),
    ]
    MessageListView(messages: $messages)
}
