//
//  UserViewModel.swift
//  MockDataDemo
//
//  Created by Haris on 21/08/2025.
//

import Foundation

class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    private let service: UserServiceProtocol

    init(service: UserServiceProtocol) {
        self.service = service
    }
  
    func loadUsers() async {
        if let users = try? await service.fetchUsers() {
            await MainActor.run {
                self.users = users
            }
        }
    }
}
