//
//  Ret.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 20/11/2025.
//

import Foundation

struct Ret: Identifiable, Codable {
    let id: UUID
    var name: String
    
    init(id: UUID = UUID(), name: String) {
        self.id = id
        self.name = name
    }
}
