//
//  TodoistApp.swift
//  Todoist
//
//  Created by Michael Asnake on 04/09/2025.
//

import SwiftUI
import SwiftData

@main
struct TodoistApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                TodoListView()
            }
            
        }.modelContainer(for: Todo.self)
    }
    init() {
        print(URL.applicationSupportDirectory.path(percentEncoded: false))
    }
}
