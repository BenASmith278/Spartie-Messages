//
//  LoginView.swift
//  Spartie Messages
//
//  Created by Ben Smith on 2/16/26.
//

import SwiftUI

private func validateLogin(username: String, password: String) -> Bool {
    if username == "spartie" && password == "messages" {
        return true
    }

    return false
}

struct LoginView: View {
    @State private var loginMessages = [Message]()

    @State private var username: String = ""
    @State private var password: String = ""

    @State private var loginFailed: Bool = false
    @State private var loginSuccess: Bool = false
    @Binding var loggedOut: Bool
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack {
            HStack {
                Text("Sign In").font(.largeTitle)
                Spacer()
            }.padding()

            MessageListView(messages: $loginMessages)

            Spacer()

            VStack {
                MyTextField("Username", text: $username).textFieldStyle(
                    .roundedBorder
                ).textInputAutocapitalization(.never).autocorrectionDisabled(
                    true
                )

                SecureField("Password", text: $password).textFieldStyle(
                    .roundedBorder
                ).textInputAutocapitalization(.never).autocorrectionDisabled(
                    true
                ).tint(highlightColor)

                Button("Sign In") {
                    loginSuccess = validateLogin(
                        username: username,
                        password: password
                    )
                    loginFailed = !loginSuccess

                    loginMessages.append(Message(message: username))
                    loginMessages.append(
                        Message(
                            message: "••••••••••"
                        )
                    )

                    if loginSuccess {
                        username = ""
                        loggedOut = false
                        loginMessages = [Message]()
                        dismiss()
                    } else {
                        loginMessages.append(Message(message: "Login Failed"))
                    }

                    password = ""
                }.buttonStyle(.glassProminent).tint(buttonColor)

                Text("Incorrect Username or Password").foregroundStyle(.red)
                    .opacity(loginFailed ? 1 : 0)
            }.padding()
        }
    }
}

#Preview {
    @Previewable @State var loggedOut: Bool = true
    LoginView(loggedOut: $loggedOut)
}
