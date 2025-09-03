//
//  swiftDataDemoApp.swift
//  swiftDataDemo
//
//  Created by Dev Soni on 02/09/25.
//

import SwiftUI
import SwiftData // S3. Import SwiftData

@main
struct swiftDataDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Dataitem.self) // S4. Create a new model container in the entry point, to create the Persistent Container. Pass array for more data types.
            // if you want more control here you can add nother parameter in modelContainer for autosave but you will also have to add somewhere "context.save()" (enabled by default) maybe in a button you add items
        }
    }
}
