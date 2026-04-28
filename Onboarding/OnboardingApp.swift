//
//  OnboardingApp.swift
//  Onboarding
//
//  Created by Onoriode Aluya on 19/04/2026.
//

import SwiftUI
import SwiftData
import CoreText

@main
struct OnboardingApp: App {

    init() {
        FontLoader.registerAll()
    }

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
