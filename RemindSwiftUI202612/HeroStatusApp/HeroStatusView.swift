//
//  HeroStatusView.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/19/26.
//

import SwiftUI


struct HeroStatusView: View {
    
    @State private var hero: Hero = .init(charactor: "용사", emblem: "shield.pattern.checkered")
    
    var body: some View {
        ZStack {
            Color.green.opacity(0.3).ignoresSafeArea()
        }
    }
}

#Preview {
    HeroStatusView()
}
