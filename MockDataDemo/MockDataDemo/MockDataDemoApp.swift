//
//  MockDataDemoApp.swift
//  MockDataDemo
//
//  Created by Haris on 21/08/2025.
//

import SwiftUI

@main
struct MockDataDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: UserViewModel(service: MockUserService()))
        }
    }
}
