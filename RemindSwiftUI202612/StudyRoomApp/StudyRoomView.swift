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
			
			VStack(alignment: .leading, spacing: 20) {
				HStack {
					Text("인원")
					Spacer()
					
					HStack(spacing: 40) {
						Button("-1") {
							reservation.people -= 1
						}
						Text("\(reservation.people)명")
						Button("+1") {
							reservation.people += 1
						}
					} //:HSTACK
				}
				
				Text(reservation.$people.currentStatus)
					
				HStack {
					Text("시간")
					Spacer()
					HStack(spacing: 40) {
						Button("-1") {
							reservation.hours -= 1
						}
						Text("\(reservation.hours)명")
						Button("+1") {
							reservation.hours += 1
						}
					} //:HSTACK
				} //:HSTACK
				
				Text(reservation.$hours.currentStatus)
			} //:VSTACK
			.font(.title3)
			.padding(30)
		} //:ZSTACK
    }
}


#Preview {
    StudyRoomView()
}
