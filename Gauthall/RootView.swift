//
//  RootView.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import SwiftUI

struct RootView: View {
    @StateObject private var vm = AuthViewModel()

    // ✅ put your iOS client id here
    private let iosClientId = "135221231784-a46v954nfrn92t7ehbof5lomg5rugcqk.apps.googleusercontent.com"

    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoggedIn {
                    DashboardView()
                        .environmentObject(vm)
                } else {
                    LoginView(iosClientId: iosClientId)
                        .environmentObject(vm)
                }
            }
            .onAppear { vm.checkSession() }
        }
    }
}
