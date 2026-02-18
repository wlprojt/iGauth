//
//  AuthAPI.swift
//  Gauthall
//
//  Created by Ricky Vishwas on 18/02/26.
//

import Foundation

struct GoogleLoginResponse: Codable {
    let success: Bool
    let token: String?
    let user: UserDto?
}

struct UserDto: Codable {
    let _id: String
    let name: String
    let email: String
    let image: String?
}

struct MeResponse: Codable {
    let user: UserDto
}

final class AuthAPI {
    // ✅ If testing local Next.js from iPhone, use your LAN IP:
    // let baseURL = URL(string: "http://192.168.1.10:3000")!
    private let baseURL = URL(string: "http://192.168.29.139:3000")!

    func googleLogin(idToken: String) async throws -> GoogleLoginResponse {
        var req = URLRequest(url: baseURL.appendingPathComponent("/api/auth/google"))
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = ["idToken": idToken, "platform": "ios"]
        req.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: req)
        return try JSONDecoder().decode(GoogleLoginResponse.self, from: data)
    }

    func me(jwt: String) async throws -> MeResponse {
        var req = URLRequest(url: baseURL.appendingPathComponent("/api/auth/me"))
        req.httpMethod = "GET"
        req.setValue("Bearer \(jwt)", forHTTPHeaderField: "Authorization")

        let (data, _) = try await URLSession.shared.data(for: req)
        return try JSONDecoder().decode(MeResponse.self, from: data)
    }
}
