//
//  Plant.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/13/26.
//

import Foundation
import Observation


@Observable
final class Plant {
	let name: String
	var needsWater: Bool
	var wateredToday: Int
	
	init(name: String, needsWater: Bool, wateredToday: Int) {
		self.name = name
		self.needsWater = needsWater
		self.wateredToday = wateredToday
	}
}
