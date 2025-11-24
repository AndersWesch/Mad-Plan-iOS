//
//  Retter.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 20/11/2025.
//
import SwiftUI

struct RetterView: View {
    @State private var retter: [Ret] = []
    @State private var showAddSheet = false
    @State private var newRetName = ""
    @State private var searchText = ""
        
    private let repo = RetRepository()
    
    var body: some View {
        List {
            ForEach(filteredRetter) { ret in
                Text(ret.name)
            }
            .onDelete(perform: deleteItems)
        }
        .navigationTitle("Retter")
        .searchable(text: $searchText, prompt: "Søg efter ret…")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    showAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .onAppear {
            retter = repo.load()
            retter = retter.sorted { $0.name.lowercased() < $1.name.lowercased() }
        }
        .sheet(isPresented: $showAddSheet) {
            NavigationView {
                Form {
                    TextField("Navn på ret", text: $newRetName)
                }
                .navigationTitle("Tilføj ret")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Annuller") {
                            showAddSheet = false
                            newRetName = ""
                        }
                    }
                    
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Tilføj") {
                            addRet(name: newRetName)
                            newRetName = ""
                            showAddSheet = false
                        }
                        .disabled(newRetName.isEmpty)
                    }
                }
            }
        }
    }
    
    var filteredRetter: [Ret] {
        if searchText.isEmpty {
            return retter
        } else {
            return retter.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }
    
    private func addRet(name: String) {
        if name.lowercased() == "import" && repo.load().isEmpty {
            retter = repo.importRetterFromBundle()
            return
        }
        
        let newRet = Ret(name: name)
        retter.append(newRet)
        repo.save(retter)
    }
    
    private func deleteItems(at offsets: IndexSet) {
        retter.remove(atOffsets: offsets)
        repo.save(retter)
    }
}
