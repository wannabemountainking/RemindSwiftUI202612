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
					ProgressView(
						"\(BasicStat.health.rawValue)   \(hero.hp)  /  \(BasicStat.maxHp.upperBound)",
						value: Double(hero.hp),
						total: Double(
							BasicStat.maxHp.upperBound
						)
					)
					
					ProgressView(
						"\(BasicStat.mana.rawValue)   \(hero.mana)  /  \(BasicStat.maxMana.upperBound)",
						value: Double(hero.mana),
						total: Double(BasicStat.maxMana.upperBound)
					)
				}
				
				Divider()
				
				HStack(spacing: 50) {
					Button("\(Action.attacked.id) \(Action.attacked.affectedAmount)") {
						hero.hp += Action.attacked.affectedAmount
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
