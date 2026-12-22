//
//  ElevatorView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/22/26.
//

import SwiftUI

struct ElevatorView: View {
	
	@State private var elevator: Elevator = .init()
	
	let columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 2)
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 20) {
				
				// header
				HStack(spacing: 20) {
					Text("🛗")
					Text("엘리베이터")
					Spacer()
				}
				.font(.title2)
				
				// main
				VStack(alignment: .center) {
					Text("현재 \(elevator.floor)층")
						.font(.title3)
					
					LazyVGrid(columns: columns) {
						// TODO: 각 층 버튼 만들기
					}
				}
				
				// record
			}
			.padding(30)
		}
    }
}

#Preview {
    ElevatorView()
}
