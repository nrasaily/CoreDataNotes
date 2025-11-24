//
//  NoteEditor.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/20/25.
//

import SwiftUI
import CoreData
struct NoteEditor: View {
    @State var title: String = ""
    @State var content: String = ""
    @State var showCancelButton: Bool = false
    @State var showSaveButton: Bool = false
    
    
    

    
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) private var ctx

    var note: Note?
    var body: some View {
        
        ScrollView {
                        VStack(alignment: .leading, spacing: 16) {

                            // MARK: Title Field
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Title")
                                    .font(.headline)
                                    .foregroundColor(.secondary)

                                TextField("Enter title...", text: $title)
                                    .padding()
                                    .background(Color(.secondarySystemBackground))
                                    .cornerRadius(12)
                            }

                            // MARK: Content Field
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Content")
                                    .font(.headline)
                                    .foregroundColor(.secondary)

                                ZStack(alignment: .topLeading) {
                                    TextEditor(text: $content)
                                        .padding(.horizontal, 10)
                                        .frame(minHeight: 250)
                                        .background(Color(.secondarySystemBackground))
                                        .cornerRadius(12)

                                    if content.isEmpty {
                                        Text("Write your thoughts here...")
                                            .foregroundColor(.gray)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 14)
                                    }
                                }
                            }
                        }
                        .padding()
                    }
        .navigationTitle(note == nil ? "New Note" : "Edit Note")
        .onAppear {
            if let note = note {
                title = note.title ?? ""
                content = note.content ?? ""
            }
        }
        .toolbar{
            //Save Button
            ToolbarItem(placement: .navigationBarTrailing){
                Button {
                    showSaveButton = true
                }label: {
                    Image(systemName: "checkmark")
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.green)
                        .clipShape(Circle())
                }
            }
            // Cancel Button
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    showCancelButton = true
                }label: {
                    Image(systemName: "multiply")
                    .foregroundColor(.white)
                    .padding(8)
                    .background(Color.red)
                    .clipShape(Circle())
                }
            }
        }
        .alert("Save note?", isPresented: $showSaveButton) {
            Button("Save") {
                // Save logic here
                if let existingNote = note {
                    existingNote.title = title
                    existingNote.content = content
                    existingNote.timestamp = Date()
                    
                } else {
                    let newNote = Note(context: ctx)
                    newNote.title = title
                    newNote.content = content
                    newNote.timestamp = Date()
                    //try? ctx.save() // Save
                    // showEditor = false
                }
                do {
                    try ctx.save()
                } catch {
                    print("Failed to save note: \(error.localizedDescription)")
                }
                
                dismiss() // Close sheet
                }
                Button("Cancel", role: .cancel) { }
            }
            
            .alert("Discard changes?", isPresented: $showCancelButton) {
                Button("Discard", role: .destructive) {
                    dismiss()
                }
                Button("Continue Editing", role: .cancel) { }
            }
        }
    }


#Preview {
    NavigationStack{
        NoteEditor()
    }
}
