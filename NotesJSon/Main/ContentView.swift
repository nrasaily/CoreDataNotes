//
//  ContentView.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/17/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var searchText: String = ""
    // 👇 Read the setting from AppStorage
    @AppStorage("darkMode") var darkMode: Bool = false
    
    var body: some View {

        TabView{
            NoteJSON(searchText: $searchText)
                .tabItem {
                    Label("Notes + JSon", systemImage: "note.text")
                }
            Spacer()
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
        .preferredColorScheme(darkMode ? .dark : .light)

    }
}

#Preview {
    ContentView()
}
