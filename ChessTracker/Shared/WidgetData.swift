//
//  WidgetStore.swift
//  ChessTracker
//
//  Created by Illia on 2026-12-01.
//

import Foundation

nonisolated struct WidgetData: Codable {
    var rating: Int
    var score: Int
}

/// Saves and loads the widget's numbers in the App Group, which the app and the widget share.
nonisolated enum WidgetStore {
    static let groupID = "group.com.illiaTkach.ChessTracker"
    static let key = "widgetData"

    /// Saves the numbers as JSON so the widget can read them.
    static func save(_ data: WidgetData) {
        let defaults = UserDefaults(suiteName: groupID)
        if let encoded = try? JSONEncoder().encode(data) {
            defaults?.set(encoded, forKey: key)
        }
    }

    static func load() -> WidgetData? {
        let defaults = UserDefaults(suiteName: groupID)
        guard let encoded = defaults?.data(forKey: key) else {
            return nil
        }
        return try? JSONDecoder().decode(WidgetData.self, from: encoded)
    }

    /// Removes the saved numbers
    static func clear() {
        UserDefaults(suiteName: groupID)?.removeObject(forKey: key)
    }
}
