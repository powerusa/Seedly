// AppState.swift
// Seedly

import SwiftUI
import Combine

@MainActor
final class AppState: ObservableObject {
    @Published var selectedTab: TabItem = .today
    @Published var currentLocation: GardenLocation?
    @Published var currentWeather: WeatherData?
    @Published var climateZone: ClimateZone?
    @Published var weatherEnabled = UserDefaults.standard.bool(forKey: "weather.enabled.v1") {
        didSet {
            UserDefaults.standard.set(weatherEnabled, forKey: "weather.enabled.v1")
            if !weatherEnabled { currentWeather = nil }
        }
    }
    @Published var isLoadingWeather = false
    @Published var temperatureUnit: TemperatureUnit = .celsius
    @Published var measurementUnit: MeasurementSystem = .metric
    
    private var cancellables = Set<AnyCancellable>()
    private let weatherService = WeatherService.shared
    private let climateEngine = ClimateEngine()
    
    init() {
        loadUserPreferences()
        observeLocationService()
    }
    
    private func observeLocationService() {
        LocationService.shared.$currentLocation
            .receive(on: DispatchQueue.main)
            .sink { [weak self] location in
                guard let self = self else { return }
                if let location = location {
                    self.currentLocation = location
                    self.climateZone = self.climateEngine.determineZone(for: location)
                    Task {
                        await self.refreshWeather()
                    }
                }
            }
            .store(in: &cancellables)
    }
    
    func refreshWeather() async {
        guard weatherEnabled else { currentWeather = nil; return }
        isLoadingWeather = true
        defer { isLoadingWeather = false }
        
        if let location = currentLocation {
            let weather = await weatherService.fetchWeather(for: location)
            guard weatherEnabled, currentLocation == location else { return }
            currentWeather = weather
            climateZone = climateEngine.determineZone(for: location)
        }
    }
    
    func refreshLocation() {
        LocationService.shared.refreshCurrentLocation()
    }
    
    func updateLocation(_ location: GardenLocation) {
        currentLocation = location
        climateZone = climateEngine.determineZone(for: location)
        Task {
            await refreshWeather()
        }
    }
    
    private func loadUserPreferences() {
        if let savedUnit = UserDefaults.standard.string(forKey: "temperatureUnit") {
            temperatureUnit = TemperatureUnit(rawValue: savedUnit) ?? .celsius
        }
        if let savedMeasurement = UserDefaults.standard.string(forKey: "measurementSystem") {
            measurementUnit = MeasurementSystem(rawValue: savedMeasurement) ?? .metric
        }
    }
}

enum TabItem: String, CaseIterable {
    case today = "Today"
    case calendar = "Calendar"
    case plants = "Plants"
    case tasks = "Tasks"
    case more = "More"
    
    var icon: String {
        switch self {
        case .today: return "leaf.fill"
        case .calendar: return "calendar"
        case .plants: return "camera.macro"
        case .tasks: return "checklist"
        case .more: return "ellipsis.circle"
        }
    }
    
    var localizedTitle: LocalizedStringKey {
        LocalizedStringKey(rawValue)
    }
}
