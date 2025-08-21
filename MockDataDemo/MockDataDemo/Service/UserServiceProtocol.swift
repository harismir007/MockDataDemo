//
//  UserServiceProtocol.swift
//  MockDataDemo
//
//  Created by Haris on 21/08/2025.
//

import Foundation

protocol UserServiceProtocol {
    func fetchUsers() async throws -> [User]
}

