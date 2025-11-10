//
//  CreateTrackView.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

import SwiftUI

struct CreateTrackView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var locationManager: LocationManager

    @StateObject private var viewModel = CreateTrackViewModel(routeGenerator: RouteGenerator())

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {

                VStack(alignment: .leading, spacing: 4) {
                    Text("Distance")
                        .font(.headline)
                    Text("\(Int(viewModel.distanceMeters / 1000)) km")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Slider(
                        value: $viewModel.distanceMeters,
                        in: 1000...20000,
                        step: 500
                    )
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Search radius")
                        .font(.headline)
                    Text("\(Int(viewModel.radiusMeters / 1000)) km")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Slider(
                        value: $viewModel.radiusMeters,
                        in: 500...10000,
                        step: 500
                    )
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Preferred direction")
                        .font(.headline)

                    Picker("Direction", selection: $viewModel.direction) {
                        ForEach(DirectionPreference.allCases) { dir in
                            Text(dir.label).tag(dir)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Toggle("Loop (start = end)", isOn: $viewModel.isLoop)

                Spacer()

                Button {
                    guard let start = locationManager.currentLocation else {
                        print("No location yet")
                        return
                    }
                    viewModel.generateRoute(from: start)
                } label: {
                    if viewModel.isGenerating {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 14))
                    } else {
                        Text("Generate route")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 14)
                                    .fill(Color.accentColor)
                            )
                    }
                }
                .disabled(viewModel.isGenerating)

            }
            .padding()
            .navigationTitle("New Track")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    CreateTrackView()
        .environmentObject(LocationManager())
}
