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
                
            }
            .padding(30)
            .environment(cafeStore)
        }
    }
}


struct CategoryBarView: View {
    
    @Environment(CafeStore.self) var cafeStore
    
    var body: some View {
        HStack(spacing: 110) {
            ForEach(MenuCategory.allCases, id: \.self) { category in
                Button(category.desc) {
                    cafeStore.selectedCategory = category
                }
                .fontWeight(cafeStore.selectedCategory.desc == category.desc ? .bold : .regular)
            }
        }
    }
}

struct MenuListView: View {
    
    @Environment(CafeStore.self) var cafeStore
    
    var body: some View {
        VStack(spacing: 2) {
            ForEach(cafeStore.menus) { menuItem in
                MenuRowView(menu: menuItem)
            }
        }
    }
}

struct MenuRowView: View {
    
    let menu: MenuItem
    
    var body: some View {
        HStack {
            Text(menu.name)
            Spacer()
        }
    }
}


#Preview {
    CafeMenuView()
}
