//
//  TankThermometerView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/27/26.
//

import SwiftUI

struct TankThermometerView: View {
	
	@State private var tanks: [Tank] = [
		Tank(name: "열대어", temperature: 26),
		Tank(name: "금붕어", temperature: 18)
	]
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 30) {
				ForEach($tanks, id: \.id) { tank in
					TankCard(tank: tank)
				}
			}
		}
    }
}

struct TankCard: View {
	
	@Binding var tank: Tank
	
	var body: some View {
		ZStack {
			Color.pink.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 10) {
				HStack {
					Text(tank.name)
					Spacer()
				}
				Text("\(tank.temperature)℃")
				HStack {
					Text("최저  \(tank.$temperature.lowest)℃")
					Text("·")
					Text("최고  \(tank.$temperature.highest)℃")
				}
				
				HStack {
					ForEach(TempCtrl.allCases, id: \.id) { upAndDown  in
						Button {
							tank.control(temp: upAndDown)
						} label: {
							Text(upAndDown.rawValue)
								.font(.headline)
								.fontWeight(.semibold)
								.frame(width: 50, height: 30)
								.foregroundStyle(Color.white)
								.contentShape(Rectangle())
								.background(Color.cyan)
								.clipShape(RoundedRectangle(cornerRadius: 5))
						}
					}
					
					Button {
						tank.reset()
					} label: {
						Text("새로 기록")
							.font(.headline)
							.fontWeight(.semibold)
							.frame(width: 100, height: 30)
							.foregroundStyle(Color.white)
							.contentShape(Rectangle())
							.background(Color.pink)
							.clipShape(RoundedRectangle(cornerRadius: 5))
					}

				}
			}
			.padding(30)
		}
		.frame(width: 250, height: 200)
		.clipShape(RoundedRectangle(cornerRadius: 15))
		.padding(50)
	}
}

#Preview {
    TankThermometerView()
}
