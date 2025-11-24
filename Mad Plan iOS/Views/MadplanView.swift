//
//  Madplan.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 20/11/2025.
//
import SwiftUI

struct MadplanView: View {
    private let service = MadplanService()
    private let repo = MadplanRepository()
    private let retRepo = RetRepository()
    
    @State private var madplan: Madplan?
    @State private var showDeleteAlert = false
    @State private var showNoRetterAlert = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                let weekdays = ["Mandag", "Tirsdag", "Onsdag", "Torsdag", "Fredag"]
                if let m = madplan {
                    ForEach(Array(m.retter.enumerated()), id: \.element.id) { index, ret in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(weekdays[index])
                                    .font(.headline)
                                Text(ret.name.isEmpty ? "-" : ret.name)
                                    .font(.title3)
                            }
                            Spacer()
                            HStack(spacing: 10) {
                                Button {
                                    replaceRet(at: index)
                                } label: {
                                    Image(systemName: "arrow.triangle.2.circlepath")
                                }
                                Button {
                                    deleteRet(at: index)
                                } label: {
                                    Image(systemName: "trash")
                                }
                            }
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                    }
                } else {
                    Text("Ingen madplan endnu")
                        .italic()
                }
            }
            .padding()
        }
        .navigationTitle("Madplan")
        .toolbar {
            // Upper left corner (Delete button)
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    showDeleteAlert = true
                } label: {
                    Image(systemName: "trash")
                }
                .disabled(madplan == nil)
            }
            
            // Upper right corner (Create button)
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    let retter = retRepo.load()

                    if retter.count < 5 {
                        showNoRetterAlert = true
                    } else {
                        madplan = service.generateAndSaveRandomMadplan()
                    }
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .alert("Slet madplan?", isPresented: $showDeleteAlert) {
            Button("Slet", role: .destructive) {
                deleteMadplan()
            }
            Button("Annuller", role: .cancel) { }
        } message: {
            Text("Er du sikker på, at du vil slette den seneste madplan?")
        }
        .alert("Ingen retter!", isPresented: $showNoRetterAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Du skal tilføje mindst 5 retter før du kan lave en madplan.")
        }
        .onAppear {
            madplan = repo.loadLatest()
        }
    }
    
    func deleteMadplan() {
        repo.deleteLatest()   // delete from disk
        madplan = repo.loadLatest()
    }
    
    func deleteRet(at index: Int) {
        guard var plan = madplan else { return }

        plan.retter[index].name = "" // Ingen ret
        madplan = plan

        // Save
        repo.save([plan])
    }
    
    func replaceRet(at index: Int) {
        let allRetter = retRepo.load()

        // Prevent crash if no retter exist
        guard !allRetter.isEmpty else { return }

        // Pick a random different ret
        let current = madplan?.retter[index]
        let alternatives = allRetter.filter { $0.id != current?.id }

        guard let newRet = alternatives.randomElement() else { return }

        // Update the madplan
        madplan?.retter[index] = newRet
        
        if let updated = madplan {
            repo.save([updated])
        }
    }
}
