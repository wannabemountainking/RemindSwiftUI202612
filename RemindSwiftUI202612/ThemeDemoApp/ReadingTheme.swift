//
//  ReadingTheme.swift
//  
//
//  Created by yoonie on 12/14/26.
//

import SwiftUI
import Observation


enum AccentChoice: CaseIterable {
    case blue
    case green
    case orange
    
    var accentColor: Color {
        switch self {
        case .blue: return Color.blue
        case .green: return Color.green
        case .orange: return Color.orange
        }
    }
}

@Observable
final class ReadingTheme {
    
    var accent: AccentChoice = AccentChoice.blue
    var isLargeText: Bool = false
    
}



