//
//  Madplan.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 24/11/2025.
//

import Foundation

struct Madplan: Identifiable, Codable {
    var id: UUID
    var retter: [Ret]   // should contain 5 items

    init(id: UUID = UUID(), retter: [Ret]) {
        self.id = id
        self.retter = retter
    }
}
