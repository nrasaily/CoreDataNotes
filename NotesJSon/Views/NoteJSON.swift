//
//  NoteJSON.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/20/25.
//

import SwiftUI
import CoreData
import UniformTypeIdentifiers

struct NoteJSON: View {
    @Environment(\.managedObjectContext) var ctx
    @Binding var searchText: String
    
    @State var showAddSheet: Bool = false
    @AppStorage("showTimestamps") var showTimestamps: Bool = true

    
    @State var showImporter: Bool = false
    @State var importedData: Data?
    
   // @State var showSettings: Bool = true
    @State var alertMessage : String? = nil
    
    @State var selectedNotes = Set<Note>()
    @State var goToExport: Bool = false
    @State private var editNote: Note? = nil
    @State private var showEditSheet = false

    
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Note.timestamp, ascending: false)],
        animation: .default
    ) private var notes: FetchedResults<Note>
    
    var body: some View {
        NavigationStack {
            NavigationLink(destination: ExportView(selectedNotes: Array(selectedNotes)), isActive: $goToExport){
                EmptyView()
            }
            
            VStack {
                
                List (selection: $selectedNotes) {
                    ForEach(notes) { note in
                        VStack(alignment: .leading) {
                            Text(note.title ?? "")
                                .font(.headline)
                            
                            Text(note.content ?? "")
                                .lineLimit(1)
                                .foregroundColor(.secondary)
                            if showTimestamps {
                                Text(note.timestamp?.formatted(date: .numeric, time: .shortened) ?? "")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        .padding(.vertical, 8)
                        .tag(note) // requirment for selection
                        .contentShape(Rectangle()) // required for tapgesture
                        .onTapGesture {
                            openEditor(note: note) // open edit screen
                        }
//                        .swipeActions(edge: .trailing) {
//                            Button("Edit") {
//                                openEditor(note: note)
//                            }.tint(.blue)
//                        }

                    }
                    .onDelete(perform: deleteNotes) // delete
                }
                .environment(\.editMode, .constant(.active))
                // Spacer()
                
            }
            .navigationTitle("Notes + JSon")
            .searchable(text: $searchText, prompt: "Search title or content")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Menu {
                        // Select All
                        Button("Select All"){
                            selectedNotes = Set(notes) // select All Notes
                        }
                        // Deselect All
                        Button("Deselect All"){
                            selectedNotes.removeAll() // clears all selection
                        }
                        
                        Divider()   // separator line
                        
                        Button(role: .destructive) {
                            deleteAllNotes()
                        } label: {
                            Label("Delete All", systemImage: "trash")
                                .foregroundStyle(Color.red)
                        }
                        
                    }label: {
                        Image(systemName: "checkmark.square")
                            .foregroundColor(.blue)
                       

                    }
                }
            

                // Export
                ToolbarItem(placement: .navigationBarTrailing){
                    Button{
                       // let url = try?
                        goToExport = true
                        
                    }label: {
                        
                        Image(systemName: "square.and.arrow.up.on.square")
                            .foregroundColor(.blue)
                    }
                }
                //Import
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button{
                        showImporter = true
                    }label: {
                        Image(systemName: "square.and.arrow.down.on.square")
                            .foregroundColor(.blue)
                    }
                }
                
                //AddList
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddSheet = true
                    }label: {
                        Image(systemName: "plus.square")
                            .foregroundColor(.blue)
                    }
                }
//                ToolbarItem(placement: .navigationBarLeading) {
//                    Button {
//                        showSettings = true
//                    }label: {
//                        Image(systemName: "gearshape")
//                            .foregroundColor(.blue)
//                    }
//                }
                ToolbarItem(placement: .bottomBar) {
                    if !selectedNotes.isEmpty {
                        Button(role: .destructive) {
                            for note in selectedNotes {
                                ctx.delete(note)
                            }
                            try? ctx.save()
                            selectedNotes.removeAll()
                        } label: {
                            Text("Delete Selected (\(selectedNotes.count))")
                        }
                    }
                }

            }
            .backgroundStyle(.blue.opacity(0.1))
            
            .sheet(isPresented: $showEditSheet){
                NavigationStack{
                    NoteEditor(note: editNote)
                        .environment(\.managedObjectContext, ctx)
                }
            }
            
            .sheet(isPresented: $showAddSheet){
                NavigationStack{
                    NoteEditor(note: nil)
                        .environment(\.managedObjectContext, ctx)
                }
            }
            .fileImporter(
                isPresented: $showImporter,
                allowedContentTypes: [.json],
                allowsMultipleSelection: false
            ) { result in
                do {
                    let urls = try result.get()
                    if let url = urls.first {
                        if let data = try? Data(contentsOf: url) {
                            importNotes(from: data)
                        }
                    }
                } catch {
                    print("Import failed: \(error.localizedDescription)")
                }
            }

        }
    }
    func deleteNotes(at offsets: IndexSet) {
        for index in offsets {
            let note = notes[index]
            ctx.delete(note)
        }
        try? ctx.save()
        
        
    }
    
    func openEditor(note: Note) {
        editNote = note
        showEditSheet = true
    }
    func importNotes(from data: Data) {
        let decoder = JSONDecoder()

        do {
            let dtos = try decoder.decode([NoteDTO].self, from: data)

            for dto in dtos {
                let newNote = Note(context: ctx)
                newNote.title = dto.title
                newNote.content = dto.content
                newNote.timestamp = dto.timestamp
            }

            try ctx.save()
            print("Imported successfully!")

        } catch {
            print("Failed to decode JSON: \(error.localizedDescription)")
        }
    }
    func deleteAllNotes() {
        for note in notes {
            ctx.delete(note)
        }
        do {
            try ctx.save()
            selectedNotes.removeAll()
            print("All notes deleted.")
        } catch {
            print("Failed to delete all notes: \(error.localizedDescription)")
        }
    }



}




#Preview {
    NoteJSON(searchText: .constant(""))
}
