//
//  RunrApp.swift
//  Runr
//
//  Created by Paul Vilau on 06.11.2025.
//

import SwiftUI

@main
struct RunrApp: App {
    @StateObject private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(locationManager)
        }
    }
}



