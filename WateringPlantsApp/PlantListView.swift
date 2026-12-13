// xcode: set sdk=iOS

//
//  PlantListView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/13/26.
//

import SwiftUI
import Observation


@Observable
class Plant: Identifiable {
    let id = UUID()
    let name: String
    var needsWater: Bool
    var wateredToday: Int
    
    init(name: String, needsWater: Bool, wateredToday: Int) {
        self.name = name
        self.needsWater = needsWater
        self.wateredToday = wateredToday
    }
}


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
                    ForEach(plantsList()) { plant in
                        PlantRowView(plant: plant)
                    }
				}
                
                Divider()
				
                Button("하루 지나기") {
                    showNextDay()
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


struct PlantRowView: View {
    
    let plant: Plant
    
    var body: some View {
        HStack {
            Text(plant.name)
            
            Spacer()
            
            Text("오늘 \(plant.wateredToday)번")
            
            Spacer()
            
            Button("물 주기") {
                plant.needsWater = false
                plant.wateredToday += 1
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    PlantListView()
}
