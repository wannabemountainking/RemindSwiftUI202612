//
//  BakeryView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/29/26.
//

import SwiftUI

struct BakeryView: View {
	
	@State private var bakery: Bakery = .init()
	@State private var customerTotal: Int = 0
	@State private var cartMessage: String = ""
	
	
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
				
				VStack(alignment: .leading) {
					ForEach(
						bakery.arrange(by: bakery.sortOption.sortingOrder),
						id: \.id,
						content: { bread in
							let _ = print("정렬함")
							BreadRowView(
								customerTotal: $customerTotal,
								bread: bread,
								message: cartMessage,
								action: { bread in
									
									guard let index = bakery.breads.firstIndex(where: { $0.id == bread.id }) else { return }
									let bun = bakery.breads[index]
									guard bun.stock > 0 else { return }
									bakery.breads[index].stock -= 1
									cartMessage = "\(bread.name)을 담았어요"
								}
							)
						}
					)
				} //:VSTACK
				
				Divider()
				
				VStack(alignment: .leading, spacing: 20) {
					Text(cartMessage)
					Text("합계  \(customerTotal)원")
				}
				
			} //:VSTACK
			.padding(20)
		} //:ZSTACK
    }//:body
}


struct BreadRowView: View {
	
	@Binding var customerTotal: Int
	let bread: Bread
	let message: String
	let action: (Bread) -> Void
	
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
				// 정비 필요
				customerTotal += bread.price
				action(bread)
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
