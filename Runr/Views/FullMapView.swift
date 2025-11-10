//
//  FullMapView.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

import SwiftUI
import MapKit

struct FullMapView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var locationManager: LocationManager

    @State private var region = MKCoordinateRegion()

    var body: some View {
        NavigationStack {
            Map(
                coordinateRegion: $region,
                interactionModes: .all,
                showsUserLocation: true,
                userTrackingMode: .constant(.none) // or .follow if you want it to auto-center
            )

                .ignoresSafeArea(edges: .bottom)
                .navigationTitle("Map")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button("Close") {
                            dismiss()
                        }
                    }
                }
        }
        .onAppear {
            if let coord = locationManager.currentLocation {
                region = MKCoordinateRegion(
                    center: coord,
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            }
        }
        .onReceive(locationManager.$currentLocation) { newLocation in
            if let coord = newLocation {
                region = MKCoordinateRegion(
                    center: coord,
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            }
        }

    }
}

#Preview {
    FullMapView()
        .environmentObject(LocationManager())
}
