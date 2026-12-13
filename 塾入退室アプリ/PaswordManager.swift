//
//  PaswordManager.swift
//  塾_入退室管理app2
//
//  Created by K on 2026/02/25.
//

import Foundation

struct PasswordManager {
    private static let key = "admin_password"
    
    static func getPassword() -> String {
        // 初期パスワードは "admin"
        return UserDefaults.standard.string(forKey: key) ?? "admin"
    }
    
    static func setPassword(_ newPassword: String) {
        UserDefaults.standard.set(newPassword, forKey: key)
    }
}
