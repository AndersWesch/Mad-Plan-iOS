//
//  ContentView.swift
//  Mad Plan iOS
//
//  Created by Anders Wesch on 18/11/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // Tab menu
        TabView() {
            // Home (Madplan) tab
            NavigationView {
                MadplanView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Madplan")
            }
            
            // Retter tab
            NavigationView {
                RetterView()
            }
            .tabItem {
                Image(systemName: "fork.knife")
                Text("Retter")
            }
        }
    }
}

#Preview {
    ContentView()
}
