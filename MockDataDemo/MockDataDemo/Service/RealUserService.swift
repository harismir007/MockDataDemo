//
//  RealUserService.swift
//  MockDataDemo
//
//  Created by Haris on 21/08/2025.
//

import Foundation

class RealUserService: UserServiceProtocol {
    func fetchUsers() async throws -> [User] {
        // Call real API
        return []
    }
}

