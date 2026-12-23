//
//  ElevatorView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/22/26.
//

import SwiftUI

struct ElevatorView: View {
	
	@State private var elevator: Elevator = .init()
	
	//LazyVGrid를 만들기 위한 [GridItem]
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
						// 각 층 버튼: 누른 버튼의 숫자를 elevator.floor에 담는 용도
						ForEach(Elevator.FLOORS, id: \.self) { floorNumber in
							
							Button {
								elevator.floor = floorNumber
							} label: {
								Text("\(floorNumber)")
									.font(.title2)
									.fontWeight(.bold)
									.foregroundStyle(.white)
									.frame(width: 100, height: 50)
									.background(Color.mint)
									.clipShape(RoundedRectangle(cornerRadius: 20))
									// contentShape를 썼는데 왜 안먹힐까? -> Label에 붙이지 않고 Button에 붙이면 원래 Label에 접근이 불가능해서 적용이 안되나?
									.contentShape(Rectangle())
									.padding(.vertical, 10)
							}
						}
					}
				}
				
				Divider()
				
				// record
				
				VStack(spacing: 10) {
					HStack(spacing: 30) {
						Text("지나온 층")
						Text(path)
						Spacer()
					}
					
					HStack(spacing: 30) {
						Text("이동 횟수")
						Text("\(numberOfUse)번")
						Spacer()
					}
				}
			}
			.padding(30)
		}
    }
	// 이동 경로를 String으로 표현
	private var path: String {
		let pathArray: [String] = elevator.$floor.map { String($0) }
		return pathArray.joined(separator: " → ")
	}
	
	// 이동 횟수 == History의 records의 요소 개수
	private var numberOfUse: Int {
		return elevator.$floor.count
	}
}

#Preview {
    ElevatorView()
}
