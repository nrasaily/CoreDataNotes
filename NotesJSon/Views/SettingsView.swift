
import SwiftUI

struct SettingsView: View {
    
    @Environment(\.dismiss) var dismiss
    
    // Example app settings (you can add more later)
    @AppStorage("darkMode") var darkMode: Bool = false
    @AppStorage("showTimestamps") var showTimestamps: Bool = true
    
    var body: some View {
        NavigationStack {
            List {
                
                // MARK: - Appearance Section
                Section(header: Text("Appearance")) {
                    Toggle("Dark Mode", isOn: $darkMode)
                    Toggle("Show Timestamps", isOn: $showTimestamps)
                }
                
                // MARK: - App Data Section
                Section(header: Text("Data")) {
                    NavigationLink {
                        StorageDetailsView()
                    } label: {
                        Label("Storage Details", systemImage: "internaldrive")
                    }
                    
                    NavigationLink {
                        BackupRestoreView()
                    } label: {
                        Label("Backup & Restore", systemImage: "arrow.clockwise.circle")
                    }
                }
                
                // MARK: - About Section
                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Developer")
                        Spacer()
                        Text("Nar Rasaily")
                            .foregroundColor(.secondary)
                    }
                }
                
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Storage Placeholder Page
struct StorageDetailsView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "internaldrive")
                .font(.system(size: 50))
                .foregroundColor(.blue)
            Text("Storage Information")
                .font(.title2)
                .bold()
            
            Text("You can show storage usage, number of notes, JSON file sizes, etc.")
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding()
            
            Spacer()
        }
        .padding()
        .navigationTitle("Storage Details")
    }
}

// MARK: - Backup Placeholder Page
struct BackupRestoreView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "arrow.clockwise.circle.fill")
                .font(.system(size: 50))
                .foregroundColor(.green)
            
            Text("Backup & Restore")
                .font(.title2)
                .bold()
            
            Text("Here you can add import/export or iCloud backup features later.")
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding()
            
            Spacer()
        }
        .padding()
        .navigationTitle("Backup & Restore")
    }
}

#Preview {
    SettingsView()
}
