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
	
	let millilitersPerCup: Int = 250
	var goalMilliliters: Int = 2000
	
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
	
	@State private var hydrationGoal: HydrationGoal = .init()
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				
			}
		}
    }
}

#Preview {
    HydrationGoalView()
}
