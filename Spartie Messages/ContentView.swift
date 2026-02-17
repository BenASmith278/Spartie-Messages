//
//  ContentView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 1/29/26.
//

import SwiftUI

struct ContentView: View {
    @State var loggedOut: Bool = false

    var body: some View {
        NavigationStack {
            MainView()
        }.fullScreenCover(isPresented: $loggedOut) {
            LoginView(loggedOut: $loggedOut)
        }
    }
}

#Preview {
    ContentView()
}
