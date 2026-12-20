//
//  HeroStatusView.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/19/26.
//

import SwiftUI


struct HeroStatusView: View {
    
	@State private var hero: Hero = .init(charactor: "용사", emblem: "shield.pattern.checkered")
	
	let columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 2)
	
    var body: some View {
        ZStack {
            Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				//header
				HStack(spacing: 20) {
					Image(systemName: hero.emblem)
						.foregroundStyle(Color.pink.opacity(0.6))
					Text(hero.charactor)
				}
				.font(.largeTitle)
				
				// content
				VStack(spacing: 10) {
					ForEach(BasicStat.allCases, id: \.self) { stat in
						ProgressView(
							"\(stat.rawValue)   \(hero.value(of: stat))  /  \(hero.maxValue(of: stat))",
							value: Double(hero.value(of: stat)),
							total: Double(hero.maxValue(of: stat))
						)
					}
				}
				
				Divider()
				
				LazyVGrid(columns: columns, spacing: 10) {
					ForEach(Action.allCases, id: \.id) { act in
						Button("\(act.id)  \(act.affectedAmount)") {
							hero.perform(action: act)
						}
						.font(.title3)
						.fontWeight(.semibold)
					}
				}
			}
			.padding(30)
        }
    }
}


#Preview {
    HeroStatusView()
}
