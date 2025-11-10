//
//  HomeView.swift
//  Runr
//
//  Created by Paul Vilau on 07.11.2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @EnvironmentObject private var locationManager: LocationManager
    @State private var showFullMap = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("Ready for a new route?")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)

                Button {
                    showFullMap = true
                } label: {
                    MapCardView()
                }
                .buttonStyle(.plain)
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Quick Actions")
                        .font(.headline)
                    Text("Later you can add shortcuts for distances, recent routes, and more.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)

                Spacer(minLength: 40)
            }
            .padding(.top, 16)
        }
        .navigationTitle("Runr")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showFullMap) {
            FullMapView()
                .environmentObject(locationManager)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
    .environmentObject(LocationManager())
}

