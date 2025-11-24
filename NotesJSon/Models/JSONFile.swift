//
//  JSONFile.swift
//  NotesJSon
//
//  Created by Nar Rasaily on 11/17/25.
//

import SwiftUI // WHY: SwiftUI needs FileDocument to work.
import UniformTypeIdentifiers // WHY: Needed to tell the system this is a .json file.


// This struct lets SwiftUI read/write JSON files using .fileExporter or .fileImporter
// WHY: SwiftUI cannot export/import raw Data directly.
// HOW: We wrap the Data inside a FileDocument so SwiftUI can handle it.
// A minimal FileDocument wrapper for exporting JSON via .fileExporter
public struct JSONFile: FileDocument {
    
    // WHAT: Declare which file types this struct can read.
    // WHY: The app must tell the system what kind of file this is.
    // HOW: UTType.json represents "a JSON file".
    public static var readableContentTypes: [UTType] = [.json]
    
    // WHAT: Stores the raw JSON data (bytes).
    // WHY: This is the actual content that gets saved to / read from a file.
    public var data: Data
    
    // WHAT: Create a JSONFile from raw Data (for exporting).
    // WHY: When exporting, we already have JSON bytes → we pass them to this initializer.
    // HOW: We simply store the Data into the struct.
    public init(data: Data) {
        self.data = data
    }
    // WHAT: Create a JSONFile from a file that the user chooses (for importing).
    // WHY: SwiftUI gives us the file contents in configuration.file.regularFileContents.
    // HOW: If the file is empty or corrupted, use empty Data() instead.
    public init(configuration: ReadConfiguration) throws {
        self.data = configuration.file.regularFileContents ?? Data()
    }

    // WHAT: Convert our Data into a FileWrapper so SwiftUI can write it to disk.
    // WHY: SwiftUI needs FileWrapper to save files.
    // HOW: We return a "regular file" wrapper that contains the JSON bytes.
    public func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        .init(regularFileWithContents: data)
    }
}

