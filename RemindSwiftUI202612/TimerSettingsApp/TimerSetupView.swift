//
//  TimerSetupView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/14/26.
//

import SwiftUI
import Observation

@Observable
final class TimerSettings {
	
	// totalSeconds만 저장하고 minutes와 seconds는 set이 있는 계산 프로퍼티로 연동시킴
	var totalSeconds: Int = 330
	
	// 계산 프로퍼티에서 set은 해당 변수가 값을 저장하는 것이 아니라 잠시 받으면 set의 로직에서 연산에 사용하고 버림. 즉 set도 연산이므로(다른 변수들의 값의 통로) 계산 프로퍼티에서 쓸 수 있음 (get도 set도 그때 그때 연산하고 버림)
	var minutes: Int {
		get {
			return totalSeconds / 60
		}
		set {
			totalSeconds = newValue * 60 + seconds
			print("minutes: \(newValue)")
		}
	}
	
	var seconds: Int {
		get {
			return totalSeconds % 60
		}
		set {
			totalSeconds = minutes * 60 + newValue
			print("seconds: \(newValue)")
		}
	}
}

enum ButtonType: CaseIterable {
	case oneMinutes
	case threeMinutes
	case fiveMinutes
	
	var desc: String {
		switch self {
		case .oneMinutes: return "1분"
		case .threeMinutes: return "3분"
		case .fiveMinutes: return "5분"
		}
	}
	
	var minutesSetting: Int {
		switch self {
		case .oneMinutes: return 1
		case .threeMinutes: return 3
		case .fiveMinutes: return 5
		}
	}
}

struct TimerSetupView: View {
	
	@State private var settings:TimerSettings = .init()
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(spacing: 20) {
				VStack(alignment: .center) {
					
					Text("\(settings.minutes.formatted(.number.precision(.integerLength(2)))) : \(settings.seconds.formatted(.number.precision(.integerLength(2))))")
					Text("총 \(settings.totalSeconds)초")
					
				}
				
				Divider()
				
				VStack {
					Stepper("분 \(settings.minutes)", value: $settings.minutes, in: 0...59, step: 1)
					Stepper("초 \(settings.seconds)", value: $settings.seconds, in: 0...59, step: 1)
				}
				
				Divider()
				
				VStack {
					HStack(spacing: 100) {
						ForEach(ButtonType.allCases, id: \.self) { btn in
							Button(btn.desc) {
								settings.minutes = btn.minutesSetting
								settings.seconds = 0
							}
						}
					}
				}
			}
			.padding(30)
			
		}
    }
}

#Preview {
    TimerSetupView()
}
