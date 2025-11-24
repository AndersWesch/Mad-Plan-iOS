//
//  Untitled.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 20/11/2025.
//

import Foundation

class RetRepository {
    private let fileName = "retter.json"
    
    private var fileURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }
    
    // Load items from file
    func load() -> [Ret] {
        let url = fileURL
        
        guard let data = try? Data(contentsOf: url) else {
            return [] // No file yet
        }
        
        return (try? JSONDecoder().decode([Ret].self, from: data)) ?? []
    }
    
    // Save items to file
    func save(_ retter: [Ret]) {
        let url = fileURL
        
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        
        if let data = try? encoder.encode(retter) {
            try? data.write(to: url, options: .atomic)
        }
    }
    
    // Load retter from retter.txt
    func importRetterFromBundle() -> [Ret] {
        // 1. Get file URL from the app bundle
        guard let url = Bundle.main.url(forResource: "retter", withExtension: "txt"),
              let contents = try? String(contentsOf: url, encoding: .utf8) else {
            return []
        }

        // 2. Split by newlines, trim whitespace, remove empty lines
        let lines = contents
            .components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        // 3. Map to Ret objects
        let retter = lines.map { name in
            Ret(name: name)
        }
        
        save(retter)
        return retter
    }
}
