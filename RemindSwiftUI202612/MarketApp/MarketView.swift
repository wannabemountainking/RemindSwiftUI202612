//
//  MarketView.swift
//  RemindSwiftUI202612
//
//  Created by yoonie on 12/30/26.
//

import SwiftUI

struct MarketView: View {
    
    @State private var market: Market = .init()
    
    var body: some View {
        ZStack {
            Color.blue.opacity(0.3).ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                HStack(spacing: 20) {
                    ForEach(MarketFilter.allCases) { filter in
                        Button {
                            market.selectedFilter = filter
                        } label: {
                            Text(filter.title)
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                                .frame(
                                    width: 115,
                                    height: 45,
                                    alignment: .center
                                )
                                .background(Color.pink.opacity(0.8))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            
                        }
                    }
                }
                
                Divider()
                
                VStack(alignment: .leading, spacing: 15) {
                    ForEach(market.filtered(by: market.selectedFilter.condition), id: \.id) { usedItem in
                        ItemRowView(item: usedItem)
                    }
                }
                
                Divider()
                
                Text("\(market.numberOfItems)개")
            } //:VSTACK
            .padding(30)
        } //:ZSTACK
    }//: Body
}


struct ItemRowView: View {
    
    let item: UsedItem
    
    var body: some View {
        HStack {
            Text(item.name)
                .frame(width: 50, alignment: .leading)
            Spacer()
            Text("\(item.price)원")
                .frame(width: 70, alignment: .trailing)
            Text(item.isLikeNew ? "✨" : "")
                .frame(width: 100, alignment: .center)
        }
    }
}

#Preview {
    MarketView()
}
