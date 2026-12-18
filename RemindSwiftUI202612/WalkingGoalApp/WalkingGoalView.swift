//
//  WalkingGoalView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/18/26.
//

import SwiftUI


enum DistanceUnit: String {
	case km = "km"
	case mile = "mile"
}

enum WalkingKey {
	static let hasSeenWelcome: String = "hasSeenWelcome"
	static let dailyStepGoal: String = "dailyStepGoal"
	static let distanceUnit: String = "distanceUnit"
}

struct WalkingGoalView: View {
	
	@AppStorage(WalkingKey.hasSeenWelcome) private var hasSeenWelcome: Bool = false
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			if hasSeenWelcome {
				GoalSummaryView()
			} else {
				WelcomeView()
			}
		}
    }
}

struct WelcomeView: View {
	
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
	
	var body: some View {
		ZStack {
			Color.pink.opacity(0.5).ignoresSafeArea()
			
			VStack(spacing: 20) {
				HStack(spacing: 20) {
					Text("목표  \(dailyStepGoal)걸음")
					Text("·")
					// TODO: 걸음 - km / mile 함수 만들기
					Text("약  ")
				}
			} //:VSTACK
		} //:ZSTACK
	}//:body

}

#Preview {
    WalkingGoalView()
}
