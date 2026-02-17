//
//  MessageView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 1/29/26.
//

import SwiftUI

struct Message: Identifiable {
    let message: String
    let date = Date()
    let id = UUID()
}

func getDateFormat(date: Date) -> String {
    let dateFormatter = DateFormatter()
    dateFormatter.locale = Locale(identifier: "en_US")
    dateFormatter.dateFormat = "M/d/yy, h:mm a"

    return dateFormatter.string(from: date)
}

struct MessageView: View {
    let message: Message
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text(message.message).font(.body).foregroundStyle(.white)
                    .padding(5)
                    .frame(
                        width: nil,
                        height: nil,
                        alignment: .center
                    ).background(highlightColor).cornerRadius(10)
            }
            HStack {
                Spacer()
                Text(getDateFormat(date: message.date)).font(.caption)
                    .foregroundStyle(.gray)
            }
        }
    }
}

#Preview {
    let message = Message(message: "Hello?")
    MessageView(message: message)
}
