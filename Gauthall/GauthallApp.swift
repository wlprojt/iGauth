//
//  GauthallApp.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import SwiftUI
import FirebaseCore
import GoogleSignIn

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}

@main
struct GauthallApp: App {
    // register app delegate for Firebase setup
      @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    
    var body: some Scene {
        WindowGroup {
            RootView()
                            .onOpenURL { url in
                                GIDSignIn.sharedInstance.handle(url)
                            }
        }
    }
}
