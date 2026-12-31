//
//  LockerView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/31/26.
//

import SwiftUI

struct LockerView: View {
	
	@State private var lockerRoom: LockerRoom = .init()
	@State private var currentNumber: Int? = nil
	@State private var message: String = ""
	@State private var myNumbers: [Int] = []
	
	let columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 3)
	
    var body: some View {
		ZStack {
			Color.blue.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				LazyVGrid(columns: columns) {
					ForEach(lockerRoom.lockers, id: \.id) { locker in
						Button {
							currentNumber = locker.number
							lockerRoom.assign(
								locker.number,
								onSuccess: {
									message = "\(locker.number) 번을 배정했어요"
									myNumbers.append(locker.number)
								},
								onFailure: {
									message = "\(locker.number)번은 사용 중이에요"
								}
							)
						} label: {
							VStack(spacing: 15) {
								Text("\(locker.number)")
									.font(.largeTitle)
									.fontWeight(.bold)
									.foregroundStyle(.white)
									.frame(width: 80, height: 80, alignment: .center)
									.background(currentNumber == locker.number ? Color.pink.opacity(0.8) : .orange)
									.clipShape(RoundedRectangle(cornerRadius: 40))
								Text(locker.status)
									.font(.title3)
									.foregroundStyle(currentNumber == locker.number ? .purple : .blue)
							}
							.padding(.bottom, 30)
						}
					} //:LOOP
				} //:GRID
				
				Divider()
				
				VStack(alignment: .leading, spacing: 20) {
					Text("\(currentNumber != nil ? message : "사물함을 골라주세요")")
					
					HStack {
						Text("내 사물함 :  ")
						if myNumbers.isEmpty {
							Text("없음")
						} else {
							Text("\(myNumbers.map { String($0) }.joined(separator: ", "))")
						}
					}
				}
			} //:VSTACK
			.padding(30)
		} //:ZSTACK
    }//:body
}


#Preview {
    LockerView()
}
