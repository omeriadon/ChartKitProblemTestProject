//
//  ContentView.swift
//  ChartKitProblemTestProject
//
//  Created by Adon Omeri on 4/2/2026.
//

import Charts
import SwiftUI

struct ContentView: View {
	@State private var selectedDate: Date?

	let data = [
		(Date().addingTimeInterval(-86400 * 6), 100.0),
		(Date().addingTimeInterval(-86400 * 5), 150.0),
		(Date().addingTimeInterval(-86400 * 4), 120.0),
		(Date().addingTimeInterval(-86400 * 3), 180.0),
		(Date().addingTimeInterval(-86400 * 2), 200.0),
		(Date().addingTimeInterval(-86400 * 1), 170.0),
		(Date(), 190.0),
	]

	var selectedPoint: (Date, Double)? {
		guard let selectedDate else { return nil }
		return data.min(by: {
			abs($0.0.timeIntervalSince(selectedDate)) < abs($1.0.timeIntervalSince(selectedDate))
		})
	}

	var body: some View {
		Chart {
			ForEach(data, id: \.0) { point in
				LineMark(
					x: .value("Date", point.0, unit: .day),
					y: .value("Value", point.1)
				)
			}
			.lineStyle(StrokeStyle(lineWidth: 4))
			.foregroundStyle(.blue)

			if let selected = selectedPoint {
				RuleMark(
					x: .value("Selected", selected.0, unit: .day)
				)
				.lineStyle(StrokeStyle(lineWidth: 4))
				.foregroundStyle(Color.gray.opacity(0.3))
				.annotation(
					position: .top,
					spacing: 0,
					overflowResolution: .init(
						x: .fit(to: .chart),
						y: .disabled
					)
				) {
					VStack(alignment: .leading, spacing: 4) {
						Text(selected.0, style: .date)
							.font(.callout)
							.foregroundStyle(.secondary)

						Text(selected.1, format: .number)
							.font(.title2.bold())
					}
					.padding(6)
					.background {
						RoundedRectangle(cornerRadius: 4)
							.foregroundStyle(Color.gray.opacity(0.12))
					}
				}
			}
		}
		.chartXSelection(value: $selectedDate)
		.frame(height: 300)
		.padding()
	}
}

#Preview {
	ContentView()
}
