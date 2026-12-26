//
//  StudyRoomView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/25/26.
//

import SwiftUI


struct StudyRoomView: View {
	
	@State private var reservation: Reservation = .init()
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 30) {
				CountRow(
					name: reservation.$people.title,
					unit: reservation.$people.unit,
					message: reservation.$people.message,
					count: $reservation.people
				)
				CountRow(
					name: reservation.$hours.title,
					unit: reservation.$hours.unit,
					message: reservation.$hours.message,
					count: $reservation.hours
				)
				
			} //:VSTACK
			.font(.title3)
			.padding(30)
		} //:ZSTACK
    }
}

struct CountRow: View {
	
	let name: String
	let unit: String
	let message: String
	@Binding var count: Int
	
	var body: some View {
		VStack(spacing: 15) {
			HStack {
				Text(name)
				Spacer()
				HStack(spacing: 40) {
					Button("-1") {
						count -= 1
					}
					Text("\(count)\(unit)")
					Button("+1") {
						count += 1
					}
				} //:HSTACK
			} //:HSTACK
			HStack {
				Text(message)
				Spacer()
			}
		}
	}
}

#Preview {
    StudyRoomView()
}
