//
//  ToDoAppApp.swift
//  ToDoApp
//
//  Created by m1 pro on 04.12.25.
//

import SwiftUI

@main
struct ToDoAppApp: App {
    @StateObject var listViewModel: ListViewModel = ListViewModel()
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ListView()
            }
            .navigationViewStyle(StackNavigationViewStyle())
            .environmentObject(listViewModel)
        }
    }
}
