//
//  LoginView.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var vm: AuthViewModel
    let iosClientId: String

    var body: some View {
        VStack(spacing: 16) {
            Text("Login").font(.largeTitle).bold()

            if let err = vm.error {
                Text(err).foregroundStyle(.red)
            }

            Button {
                vm.signInWithGoogle(clientId: iosClientId)
            } label: {
                Text(vm.loading ? "Signing in..." : "Sign in with Google")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(vm.loading)

            Spacer()
        }
        .padding()
    }
}
