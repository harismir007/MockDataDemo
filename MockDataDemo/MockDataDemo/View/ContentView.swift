//
//  ContentView.swift
//  MockDataDemo
//
//  Created by Haris on 21/08/2025.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: UserViewModel
    
    var body: some View {
        List(viewModel.users) { user in
            VStack(alignment: .leading) {
                Text(user.name).font(.headline)
                Text(user.email).font(.subheadline)
            }
        }
        .onAppear() {
            Task {
                await self.viewModel.loadUsers()
            }
        }
    }
}

#Preview {
    ContentView(viewModel: UserViewModel(service: MockUserService()))
}
