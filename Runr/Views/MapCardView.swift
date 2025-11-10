//
//  MapCardView.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

import SwiftUI
import MapKit

struct MapCardView: View {
    @EnvironmentObject private var locationManager: LocationManager

    @State private var region = MKCoordinateRegion()


    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Map(
                coordinateRegion: $region,
                interactionModes: [],
                showsUserLocation: true,
                userTrackingMode: .constant(.none)
            )

                .frame(height: 220)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

            LinearGradient(
                colors: [Color.black.opacity(0.6), .clear],
                startPoint: .bottom,
                endPoint: .center
            )
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                Text("Your next run")
                    .font(.headline)
                    .foregroundColor(.white)
                Text("Tap to open the map")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding()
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
    MapCardView()
        .padding()
        .environmentObject(LocationManager())
}
