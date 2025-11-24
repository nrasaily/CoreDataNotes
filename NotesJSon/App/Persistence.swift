//
//  Persistence.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/17/25.
//
//import Foundation
import CoreData

final class PersistenceController {
    static let shared = PersistenceController()
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "Model")
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores {
            desc, error in
            if let error = error as NSError?
            {
                fatalError("Unresolved Core Data error \(error), \(error.userInfo)")
            }
            #if DEBUG
            print("📦 Store Url:", desc.url?.path ?? "nil")
            print(" Entities:", self.container.managedObjectModel.entitiesByName.keys.sorted())
            #endif
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }
}
//| Code                   | Meaning                                 |
//| ---------------------- | --------------------------------------- |
//| `loadPersistentStores` | Load the database (SQLite)              |
//| `desc`                 | Info about the loaded store             |
//| `error`                | Error if loading failed                 |
//| `if let error = error` | Check if there was an error             |
//| `as NSError?`          | Get detailed error info                 |
//| `fatalError(...)`      | Stop app because the database is broken |

