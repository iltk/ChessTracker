//
//  ChessTrackerWidget.swift
//  ChessTrackerWidget
//
//  Created by Illia on 2026-12-01.
//

import WidgetKit
import SwiftUI

struct ChessEntry: TimelineEntry {
    let date: Date
    let data: WidgetData?
}

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> ChessEntry {
        ChessEntry(date: Date(), data: WidgetData(rating: 1200, score: 55))
    }

    func getSnapshot(in context: Context, completion: @escaping (ChessEntry) -> Void) {
        let data = WidgetStore.load() ?? WidgetData(rating: 1200, score: 55)
        completion(ChessEntry(date: Date(), data: data))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ChessEntry>) -> Void) {
        let entry = ChessEntry(date: Date(), data: WidgetStore.load())
        completion(Timeline(entries: [entry], policy: .never))
    }
}

struct ChessTrackerWidgetEntryView: View {
    let entry: ChessEntry

    var body: some View {
        if let data = entry.data {
            VStack(alignment: .leading, spacing: 4) {
                Text("Chess Tracker")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("\(data.rating)")
                    .font(.largeTitle.bold())
                Text("Rapid rating")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("\(data.score)% score")
                    .font(.headline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        } else {
            Text("Open Chess Tracker to import your games")
                .font(.caption)
                .multilineTextAlignment(.center)
        }
    }
}

struct ChessTrackerWidget: Widget {
    let kind = "ChessTrackerWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            ChessTrackerWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
        .configurationDisplayName("Chess Tracker")
        .description("Your rapid rating and overall score.")
        .supportedFamilies([.systemSmall])
    }
}

#Preview(as: .systemSmall) {
    ChessTrackerWidget()
} timeline: {
    ChessEntry(date: .now, data: WidgetData(rating: 446, score: 55))
    ChessEntry(date: .now, data: nil)
}
