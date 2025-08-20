//
//  VinylsAppApp.swift
//  VinylsApp
//
//  Created by Chabane on 28/07/2025.
//

import SwiftUI

@main
struct VinylsApp: App {
    @StateObject private var vm = VinylsViewModel()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                VinylListView()
            }
            .environmentObject(vm)
        }
    }
}
