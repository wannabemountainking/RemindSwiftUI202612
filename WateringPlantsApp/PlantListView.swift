//
//  PlantListView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/13/26.
//

import SwiftUI

struct PlantListView: View {
	
	@State private var plants: [Plant] = [
		Plant(name: "몬스테라", needsWater: true, wateredToday: 0),
		Plant(name: "선인장", needsWater: false, wateredToday: 1),
		Plant(name: "고사리", needsWater: true, wateredToday: 0),
		Plant(name: "산세베리아", needsWater: false, wateredToday: 2)
	]
	
	@State private var showPlantsNeedsWater: Bool = false
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 30) {
				VStack {
					HStack {
						Text("🌱  물 줄 식물 \(plantsNeedsWaterCount) / \(plantsTotal)")
						Spacer()
					}
					
					Toggle("물 줄 식물만 보기", isOn: $showPlantsNeedsWater)
				}
				
				Divider()
				
				VStack(alignment: .leading) {
					ForEach(plantsList(), id: \.self) { plant in
						PlantRowView(plant: plant)
					}
				}
				
				Spacer()
			}
			.padding(30)
		}
    }

	private var plantsNeedsWaterCount: Int { plants.count(where: { $0.needsWater }) }
	
	private var plantsTotal: Int { plants.count }
	
	private func plantsList() -> [Plant] {
		if showPlantsNeedsWater {
			return plants.filter { $0.needsWater }
		} else {
			return plants
		}
	}
	
	private func showNextDay() {
		plants.forEach {
			$0.needsWater = true
			$0.wateredToday = 0
		}
	}
}

#Preview {
    PlantListView()
}
