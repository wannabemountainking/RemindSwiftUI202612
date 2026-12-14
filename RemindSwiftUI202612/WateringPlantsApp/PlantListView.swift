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
final class Plant: Identifiable {
	// ForEach는 항목 구분이 필요해서 Identifiable만 채택
	// class는 객체 자체가 id가 되므로 id를 직접 만들 필요 없음(struct는 필요) -> 객체는 참조로 메모리의 위치(주소)를 하나 받는데 id가 이걸 바탕으로 만든 값임
	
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
						Text("🌱  물 줄 식물 \(plantsNeedWaterCount) / \(plantsTotal)")
						Spacer()
					}
					
					Toggle("물 줄 식물만 보기", isOn: $showPlantsNeedsWater)
				}
				
				Divider()
				
				VStack(alignment: .leading) {
                    ForEach(plantsList()) { plant in
						// 여기서 plant는 class(참조로 원본 데이터 변경 가능)이고 @Observable(이 객체가 변경되면 화면이 다시 그려짐)이기 때문에 $을 넣을 필요가 없음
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

	private var plantsNeedWaterCount: Int { plants.count(where: { $0.needsWater }) }
	
	private var plantsTotal: Int { plants.count }
	
	// 물 줄 식물만 보기 / 전체 의 화면전환 시 사용될 각각의 [Plant]를 리턴함
	private func plantsList() -> [Plant] {
		if showPlantsNeedsWater {
			return plants.filter { $0.needsWater }
		} else {
			return plants
		}
	}
	
	// 다음날 초기화 코드로 plants에 직접 접근해 Plant 객체의 속성을 초기화함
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
            
			// plant는 plants의 해당 Plant 객체를 참조하므로 여기서 바꾸면 plants의 Plant 객체의 속성도 변경됨
			// 다시 그려지는 것은 Plant 속성을 body에서 읽은 View임 메인뷰는 물 줄 식물 수와 걸러진 목록을 만들면서 needsWater를 읽고, PlantRowView는 wateredToday를 읽으니 둘 다 그려짐. plants 배열 자체는 바뀌지 않음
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
