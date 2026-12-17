//
//  CafeMenuView.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/16/26.
//

import SwiftUI


struct CafeMenuView: View {
    
    @State private var cafeStore: CafeStore = .init()
    
    var body: some View {
        ZStack {
            Color.green.opacity(0.3).ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                CategoryBarView()
                
                Divider()
                
                MenuListView()
                
				Divider()
				
				DiscountView()
            }
            .padding(30)
            .environment(cafeStore)
        }
    }
}


struct CategoryBarView: View {
    
	// MenuCategory를 기준으로 목록을 보여줌
	// 클릭하면 해당 MenuCategory로 된 cafeStore의 현재 selectedCategory를 변경시켜 거른 결과를 목록으로 보여줌
    @Environment(CafeStore.self) var cafeStore
    
    var body: some View {
        HStack {
            ForEach(MenuCategory.allCases, id: \.self) { category in
				Spacer()
                Button(category.desc) {
                    cafeStore.selectedCategory = category
                }
				.font(.title2)
                .fontWeight(cafeStore.selectedCategory.desc == category.desc ? .bold : .regular)
				Spacer()
            }
        }
    }
}

struct MenuListView: View {
    
	// cafeStore의 menus, 전체 수, 판매중 수를 받기 위해 환경상태변수로 cafeStore 받음
    @Environment(CafeStore.self) var cafeStore
    
    var body: some View {
        VStack(spacing: 2) {
            ForEach(cafeStore.visibleItems) { menuItem in
                MenuRowView(menu: menuItem)
					.font(.body)
					.padding(.vertical, 7)
            }
			
			HStack {
				Text("판매 중  \(cafeStore.onSaleCount) ")
				Text("/")
				Text("전체  \(cafeStore.totalCount)")
				
				Spacer()
			}
			.font(.headline)
			.padding(.vertical, 20)
        }
    }
}

struct MenuRowView: View {
	
	// 할인가를 표현하기 위해 환경 상태변수 cafeStore의 메서드 discounted를 쓰고
	// 각 아이템에 적용하기 위해 부모뷰로부터 menu를 받음 -> @Observable + class 형태여서 변경이 바로 반영되고 화면도 다시 그려짐
	@Environment(CafeStore.self) var cafeStore
    @Bindable var menu: MenuItem
	
    var body: some View {
        HStack {
            Text(menu.name)
				.foregroundStyle(menu.isSoldOut ? .gray : .accentColor)
				.padding(.trailing, 20)
			
			Text("\(cafeStore.discounted(menuItem: menu))원")
				.padding(.trailing, 20)

			Toggle(menu.isSoldOut ? "품절" : "재고있음", isOn: $menu.isSoldOut)
        }
    }
}

struct DiscountView: View {
	// Stepper를 사용해서 할인가를 바꾸는 뷰.
	// 환경상태변수로 cafeStore를 받아 Bindable로 바꿔주고 Stepper의 $ 값에 대입
	@Environment(CafeStore.self) var cafeStore
	
	var body: some View {
		
		@Bindable var cafeStore = cafeStore
		
		Stepper(
			"할인 \(cafeStore.discountPercent)%",
			value: $cafeStore.discountPercent,
			in: 0...50,
			step: 10
		)
	}
}


#Preview {
    CafeMenuView()
}
