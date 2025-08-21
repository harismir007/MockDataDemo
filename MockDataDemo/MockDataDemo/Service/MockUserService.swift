//
//  MockUserService.swift
//  MockDataDemo
//
//  Created by Haris on 21/08/2025.
//

import Foundation

class MockUserService: UserServiceProtocol {
    
    func fetchUsers() async throws -> [User] {
        return loadMockUsers()
    }
    
    private func loadMockUsers() -> [User] {
        guard let url = Bundle.main.url(forResource: "mock_users", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let users = try? JSONDecoder().decode([User].self, from: data) else {
            return []
        }
        return users
    }
}
