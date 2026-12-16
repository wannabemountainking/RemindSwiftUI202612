//
//  ReadingTheme.swift
//  
//
//  Created by yoonie on 12/14/26.
//

import SwiftUI
import Observation


// 설정의 종류 enum
enum AccentChoice: CaseIterable {
    case blue
    case green
    case orange
    
	// 설정의 버튼명
	var desc: String {
		switch self {
		case .blue: return "파랑"
		case .green: return "초록"
		case .orange: return "주황"
		}
	}
	
	// 설정의 글자 색깔
    var accentColor: Color {
        switch self {
        case .blue: return Color.blue
        case .green: return Color.green
        case .orange: return Color.orange
        }
    }
}

// AccentChoice와 isLargeText를 속성으로 들고 있는 속성 세트 객체
@Observable
final class ReadingTheme {
    
    var accent: AccentChoice = AccentChoice.blue
    var isLargeText: Bool = false
    
}



