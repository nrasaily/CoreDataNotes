//
//  NotesJSonApp.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/17/25.
//
import CoreData
import SwiftUI

@main
struct NotesJSonDemoApp: App {
    let persistenceController = PersistenceController.shared
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext,
                              persistenceController.container.viewContext)
        }
    }
}
