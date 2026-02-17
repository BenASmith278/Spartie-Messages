//
//  Spartie_MessagesApp.swift
//  Spartie Messages
//
//  Created by Ben Smith on 1/29/26.
//

import SwiftUI

let buttonColor = Color.indigo
let highlightColor = Color.purple
let secondaryHighlightColor = Color.pink

func MyTextField(_ placeholder: String, text: Binding<String>) -> some View {
    return TextField(placeholder, text: text).tint(
        highlightColor
    )
}

@main
struct Spartie_MessagesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
