//
//  AuthViewModel.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import Foundation
import GoogleSignIn
internal import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var user: UserDto? = nil
    @Published var loading = false
    @Published var error: String? = nil
    @Published var isLoggedIn = false

    private let api = AuthAPI()
    private let store = TokenStore()

    func checkSession() {
        if let token = store.get() {
            Task { await loadMe(token: token) }
        }
    }

    func signInWithGoogle(clientId: String) {
        error = nil

        guard let rootVC = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow?.rootViewController })
            .first else {
            error = "No root view controller"
            return
        }

        loading = true

        GIDSignIn.sharedInstance.configuration = GIDConfiguration(clientID: clientId)

        GIDSignIn.sharedInstance.signIn(withPresenting: rootVC) { [weak self] result, err in
            guard let self else { return }
            if let err = err {
                Task { @MainActor in
                    self.loading = false
                    self.error = err.localizedDescription
                }
                return
            }

            guard let idToken = result?.user.idToken?.tokenString else {
                Task { @MainActor in
                    self.loading = false
                    self.error = "No idToken"
                }
                return
            }

            Task { await self.exchangeWithBackend(idToken: idToken) }
        }
    }

    private func exchangeWithBackend(idToken: String) async {
        do {
            let res = try await api.googleLogin(idToken: idToken)
            guard let jwt = res.token else {
                self.loading = false
                self.error = "Backend did not return JWT"
                return
            }

            store.save(jwt)
            self.isLoggedIn = true
            self.loading = false

            // load user profile
            await loadMe(token: jwt)
        } catch {
            self.loading = false
            self.error = error.localizedDescription
        }
    }

    func loadMe(token: String? = nil) async {
        do {
            let jwt = token ?? store.get()
            guard let jwt else {
                self.error = "No token found"
                self.isLoggedIn = false
                return
            }

            let me = try await api.me(jwt: jwt)
            self.user = me.user
            self.isLoggedIn = true
        } catch {
            store.clear()
            self.user = nil
            self.isLoggedIn = false
            self.error = "Unauthorized"
        }
    }

    func logout() {
        store.clear()
        user = nil
        isLoggedIn = false
        error = nil
    }
}
