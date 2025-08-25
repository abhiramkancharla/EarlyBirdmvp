//
//  DataAppApp.swift
//  DataApp
//
//  Created by Abhiram Kancharla on 12/26/24.
//

import FirebaseCore
import SwiftUI

@main
struct DataAppApp: App {
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
