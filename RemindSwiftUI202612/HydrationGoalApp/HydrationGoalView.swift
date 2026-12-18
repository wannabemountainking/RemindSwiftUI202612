//
//  HydrationGoalView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/18/26.
//

import SwiftUI
import Observation


@Observable
final class HydrationGoal {
	// 1컵의 ml 양
	var millilitersPerCup: Int = 250
	// 목표 ml
	var goalMilliliters: Int = 2000
	
	// 목표 컵수( 컵수를 변동시켜서 목표량이 바뀜 (set 사용)
	var goalCups: Int {
		get {
			return Int(goalMilliliters / millilitersPerCup)
		}
		set {
			goalMilliliters = newValue * millilitersPerCup
		}
	}
}

struct HydrationGoalView: View {
	
	@State private var goal: HydrationGoal = .init()
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 30) {
				HStack(spacing: 30) {
					Text("하루 목표")
					Text("\(goal.goalMilliliters)ml")
					Spacer()
				} //:HSTACK
				VStack(alignment: .leading, spacing: 5) {
					Stepper("목표 \(goal.goalCups)컵", value: $goal.goalCups, in: 1...12, step: 1)
					Text("1컵 = \(goal.millilitersPerCup)ml")
				}
			} //:VSTACK
			.padding(30)
		} //:ZSTACK
    } //:BODY
}

#Preview {
    HydrationGoalView()
}
