//
//  BakeryView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/29/26.
//

import SwiftUI

struct BakeryView: View {
	
	@State private var bakery: Bakery = .init()
	@State private var shoppingAmount: Int = 0
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 30) {
				HStack {
					ForEach(SortOption.allCases) { option in
						Button {
							bakery.sortOption = option
						} label: {
							Text(option.title)
								.font(.headline)
								.fontWeight(.semibold)
								.frame(height: 40)
								.frame(maxWidth: .infinity)
								.foregroundStyle(Color.white)
								.padding(.horizontal, 10)
								.background(Color.mint)
								.clipShape(RoundedRectangle(cornerRadius: 8))
						}
					} //:LOOP
				} //:HSTACK
				
				Divider()
				
				Divider()
				
				VStack(alignment: .leading) {
					
				}
				
			} //:VSTACK
			.padding(20)
		} //:ZSTACK
    }//:body
}


struct BreadRowView: View {
	
	@Binding var bread: Bread
	@Binding var shoppingAmount: Int
	
	var body: some View {
		HStack(spacing: 20) {
			Text(bread.name)
				.frame(width: 70, alignment: .leading)
			Spacer()
			Text("\(bread.price)원")
				.frame(width: 70, alignment: .leading)
			Text("\(bread.stock)개")
				.frame(width: 30, alignment: .leading)
			Button {
				shoppingAmount += bread.price
				// 정비 필요
				bread.stock -= 1
			} label: {
				Text("담기")
					.fontWeight(.semibold)
					.frame(width: 70, height: 35, alignment: .center)
					.foregroundStyle(.white)
					.background(Color.orange)
					.clipShape(RoundedRectangle(cornerRadius: 6))
			}
		} //:HSTACK
	}//:body
}

#Preview {
    BakeryView()
}
