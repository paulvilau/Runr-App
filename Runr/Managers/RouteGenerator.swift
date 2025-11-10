//
//  RouteGenerator.swift
//  Runr
//
//  Created by Paul Vilau on 10.11.2025.
//

import Foundation
import CoreLocation

protocol RouteGeneratorProtocol {
    func generateRoute(from start: CLLocationCoordinate2D,
                       settings: RouteSettings,
                       completion: @escaping (Result<Route, Error>) -> Void)
}

enum RouteGeneratorError: Error {
    case failed
}

class RouteGenerator: RouteGeneratorProtocol {
    func generateRoute(from start: CLLocationCoordinate2D,
                       settings: RouteSettings,
                       completion: @escaping (Result<Route, Error>) -> Void) {

        // Dummy loop for now: small triangle around start
        let point1 = CLLocationCoordinate2D(
            latitude: start.latitude + 0.001,
            longitude: start.longitude
        )
        let point2 = CLLocationCoordinate2D(
            latitude: start.latitude + 0.001,
            longitude: start.longitude + 0.001
        )

        let coords = [
            Coordinate(start),
            Coordinate(point1),
            Coordinate(point2),
            Coordinate(start)
        ]

        let route = Route(
            id: UUID().uuidString,
            createdAt: Date(),
            distanceMeters: 300,
            isLoop: settings.isLoop,
            points: coords
        )

        completion(.success(route))
    }
}
