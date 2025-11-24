//
//  MadplanRepository.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 24/11/2025.
//

import Foundation

class MadplanRepository {
    private let fileName = "madplaner.json"
    
    private var fileURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }
    
    func load() -> [Madplan] {
        let url = fileURL
        
        guard let data = try? Data(contentsOf: url) else {
            return []
        }
        
        return (try? JSONDecoder().decode([Madplan].self, from: data)) ?? []
    }
    
    func loadLatest() -> Madplan? {
        let all = load()
        return all.last // last = newest added
    }
    
    func save(_ madplaner: [Madplan]) {
        let url = fileURL
        
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        
        if let data = try? encoder.encode(madplaner) {
            try? data.write(to: url, options: .atomic)
        }
    }
    
    func deleteLatest() {
        var all = load()
        guard !all.isEmpty else { return }

        all.removeLast()   // delete only the newest madplan
        save(all)
    }
}

