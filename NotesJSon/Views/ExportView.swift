//
//  ExportView.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/23/25.
//

import SwiftUI
import UniformTypeIdentifiers


struct ExportView: View {
    
    let selectedNotes: [Note] // recieves an array of Notes from noteJSON
    
    // Fetch all notes from export
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Note.timestamp, ascending: false)]
    ) private var allNotes: FetchedResults<Note>
    
    // Export states
    @State private var exportData: Data?
    @State private var showFileExporter = false
    @State private var exportFileName = "notesExport"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Export Notes")
                .font(.largeTitle)
                .bold()
                .padding(.top)
            
            Text("Choose what types of notes you want to export.")
                .foregroundColor(.gray)
                .padding(.bottom, 20)
            
            // MARK: card 1 - Export Selected Notes
            exportCard(
                title: "Export Selected Notes",
                subtitle: "\(selectedNotes.count) notes selected",
                systemImage: "checkmark.circle.fill",
                color: .blue
            ) {
                exportJSON(from: selectedNotes)
            }
            
            // MARK: Card 2 - export all notes
            exportCard(
                title: "Export All Notes",
                subtitle: "\(allNotes.count) notes available",
                systemImage: "tray.full.fill",
                color: .green
            ) {
                exportJSON(from: Array(allNotes))
            }
            
            // MARK: Card 3 - Export Custom (future use)
            exportCard(
                title: "Export Custom Range",
                subtitle: "Choose your own note range",
                systemImage: "slider.horizontal.3",
                color: .orange
            ) {
                // For future custom export
                exportJSON(from: Array(allNotes))
            }
            Spacer()
        }
        .padding()
        
        .fileExporter(
            isPresented: $showFileExporter,
            document: JSONFile(data: exportData ?? Data()),
            contentType: .json,
            defaultFilename: exportFileName
        ) { result in
            do { _ = try result.get()
                print("Saved successfully.")
            } catch { print("Could not save file. Error: \(error.localizedDescription)") }
            
        }
        .navigationTitle(Text("Export"))
        .navigationBarTitleDisplayMode(.inline)
    }
    // MARK: - Export Helper
    func exportJSON(from notes: [Note]) {
        let dtos = makeDTOs(from: notes)
        
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        
        if let data = try? encoder.encode(dtos) {
            exportData = data
            showFileExporter = true
        }
    }
    // MARK: - UI Card View
    @ViewBuilder
    func exportCard(
        title: String,
        subtitle: String,
        systemImage: String,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        
        Button(action: action) {
            HStack(spacing: 16) {
                
                Image(systemName: systemImage)
                    .font(.system(size: 38))
                    .foregroundColor(.white)
                    .padding()
                    .background(color)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.1), radius: 5, y: 4)
        }
    }
    
    
}
