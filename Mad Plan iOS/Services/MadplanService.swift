//
//  MadplanService.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 24/11/2025.
//

import Foundation

class MadplanService {
    
    private let retterRepo = RetRepository()
    private let madplanRepo = MadplanRepository()

    /// Generates a new madplan consisting of 5 random retter.
    func generateRandomMadplan() -> Madplan? {
        let retter = retterRepo.load()

        // TODO insert Pasta for missing retter
        guard retter.count >= 5 else {
            print("Not enough retter to generate a madplan")
            return nil
        }

        let randomFive = Array(retter.shuffled().prefix(5))
        return Madplan(retter: randomFive)
    }

    /// Generates a madplan and saves it to storage.
    func generateAndSaveRandomMadplan() -> Madplan? {
        guard let madplan = generateRandomMadplan() else { return nil }

        var madplaner = madplanRepo.load()
        madplaner.append(madplan)
        madplanRepo.save(madplaner)

        return madplan
    }

    func loadLatestMadplan() -> Madplan? {
        return madplanRepo.loadLatest()
    }
}

