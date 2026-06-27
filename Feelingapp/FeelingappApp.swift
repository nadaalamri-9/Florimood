//
//  FeelingappApp.swift
//  Feelingapp
//
//  Created by Norah on 02/07/1447 AH.
//

import SwiftUI

@main
struct FeelingappApp: App {
    @StateObject var moodStore = MoodStore()
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(moodStore)
        }
    }
    
}
