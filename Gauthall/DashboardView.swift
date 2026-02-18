//
//  DashboardView.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var vm: AuthViewModel

    var body: some View {
        VStack(spacing: 10) {
            if let user = vm.user {
                Text("Welcome, \(user.name) 👋").font(.title2).bold()
                Text(user.email).foregroundStyle(.secondary)
            } else {
                Text("Loading profile...")
            }

            Button("Logout") {
                vm.logout()
            }
            .buttonStyle(.bordered)
            .padding(.top, 20)

            Spacer()
        }
        .padding()
        .task {
            await vm.loadMe()
        }
    }
}
