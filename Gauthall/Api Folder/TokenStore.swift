//
//  TokenStore.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import Foundation

final class TokenStore {
    private let key = "jwt_token"

    func save(_ token: String) {
        UserDefaults.standard.set(token, forKey: key)
    }

    func get() -> String? {
        UserDefaults.standard.string(forKey: key)
    }

    func clear() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
