//
//  CreateTrackViewModel.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

// ViewModels/CreateTrackViewModel.swift (only the relevant part)

import Foundation
import CoreLocation

class CreateTrackViewModel: ObservableObject {
    @Published var distanceMeters: Double = 5000
    @Published var radiusMeters: Double = 2000
    @Published var direction: DirectionPreference = .random
    @Published var isLoop: Bool = true

    @Published var isGenerating: Bool = false
    @Published var generatedRoute: Route?

    private let routeGenerator: RouteGeneratorProtocol

    init(routeGenerator: RouteGeneratorProtocol) {
        self.routeGenerator = routeGenerator
    }

    func generateRoute(from start: CLLocationCoordinate2D) {
        let settings = RouteSettings(
            distanceMeters: distanceMeters,
            radiusMeters: radiusMeters,
            direction: direction,
            isLoop: isLoop
        )

        isGenerating = true

        routeGenerator.generateRoute(from: start, settings: settings) { [weak self] result in
            DispatchQueue.main.async {
                guard let self else { return }
                self.isGenerating = false
                switch result {
                case .success(let route):
                    self.generatedRoute = route
                case .failure(let error):
                    print("Failed to generate route: \(error)")
                }
            }
        }
    }
}
