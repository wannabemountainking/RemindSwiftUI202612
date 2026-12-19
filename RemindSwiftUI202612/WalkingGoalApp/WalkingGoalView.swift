//
//  WalkingGoalView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/18/26.
//

import SwiftUI


enum DistanceUnit: String, CaseIterable {
    
    static let stepsToKm: Double = 0.0007
    static let kmToMile: Double = 1 / 1.609
    
	case km = "km"
	case mile = "mile"
}

enum WalkingKey {
	static let hasSeenWelcome: String = "hasSeenWelcome"
	static let dailyStepGoal: String = "dailyStepGoal"
	static let distanceUnit: String = "distanceUnit"
}

struct WalkingGoalView: View {
	// WelcomeView에서 저장한 hasSeenWelcome을 읽기 위해 선언 (WelcomeView에서 딱 한 번 true로 바꿔 줌)
	@AppStorage(WalkingKey.hasSeenWelcome) private var hasSeenWelcome: Bool = false
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			// hasSeenWelcome을 확인하면서 이 변수가 WelcomeView에서 false로 바뀌었는지를 확인함
			if hasSeenWelcome {
				GoalSummaryView()
			} else {
				WelcomeView()
			}
		}
    }
}

struct WelcomeView: View {
	// hasSeenWelcome 을 @AppStorage(UserDefaults)에 저장함으로써 한번 true가 되면 다음부터 보이지 않음
	@AppStorage(WalkingKey.hasSeenWelcome) private var hasSeenWelcome: Bool = false
	
	var body: some View {
		VStack(spacing: 50) {
			Text("👟 걷기 목표에 오신 걸 환영해요")
			
			Button("시작하기") {
				hasSeenWelcome = true
			}
		}
	}
}

struct GoalSummaryView: View {
	
	@AppStorage(WalkingKey.dailyStepGoal) private var dailyStepGoal: Int = 8_000
	@AppStorage(WalkingKey.distanceUnit) private var distanceUnit: DistanceUnit = .km
	@AppStorage(WalkingKey.hasSeenWelcome) private var hasSeenWelcome: Bool = false
	
	var body: some View {
        
		ZStack {
			Color.pink.opacity(0.5).ignoresSafeArea()
			
			VStack(spacing: 20) {
				
                // Header
				HStack(spacing: 20) {
					Text("목표  \(dailyStepGoal)걸음")
					Text("·")
					
					Text("약 \(distanceInString(step: dailyStepGoal))\(distanceUnit.rawValue)")
                    Spacer()
				} //:HSTACK
                
                Divider()
                
                // Content
                VStack(alignment: .leading, spacing: 15) {
                    
                    Stepper("하루 목표   \(dailyStepGoal)걸음", value: $dailyStepGoal, in: 1_000...20_000, step: 1_000)
                    
                    HStack(spacing: 60) {
                        Text("거리 단위")
						
						ForEach(DistanceUnit.allCases, id: \.self) { unit in
							Button(unit.rawValue) { distanceUnit = unit }
								.font(.title3)
								.fontWeight(distanceUnit == unit ? Font.Weight.bold : .light)
						}
                    }
                }
				
				Divider()
				
				// footer
				Button("처음 상태로") {
					reset()
				}
			
			} //:VSTACK
            .padding(30)
		} //:ZSTACK
	}//:body
}

extension GoalSummaryView {
	
	func reset() {
		dailyStepGoal = 8_000
		distanceUnit = .km
		hasSeenWelcome = false
	}
    
	// 걸음 -> km / mile 함수 만들기
    func goalDistance(step: Int) -> Double {
        switch distanceUnit {
        case .km:
            return Double(step) * DistanceUnit.stepsToKm
        case .mile:
            return Double(step) * DistanceUnit.stepsToKm * DistanceUnit.kmToMile
        }
    }
	
	// km / mile로 환산된 거리 -> 문자열로 만들기
	func distanceInString(step: Int) -> String {
		let goal = goalDistance(step: step)
		return goal.formatted(.number.precision(.fractionLength(1)))
	}
}

#Preview {
    WalkingGoalView()
}
