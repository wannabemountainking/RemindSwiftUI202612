//
//  PodcastView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 1/2/27.
//

import SwiftUI

struct PodcastView: View {
	
	@State private var log: PodcastLog = .init()
	
    var body: some View {
		ZStack {
			// Background Color
			Color.green.opacity(0.3).ignoresSafeArea()
			
			// Content
			VStack(alignment: .leading, spacing: 20) {
				// 다 들은 것만 토글
				Toggle("다 들은 것만", isOn: $log.isFinishedOnly)
					.font(.title2)
				Divider()
				
				// 총 길이와 평균
				VStack(spacing: 15) {
					HStack(spacing: 20) {
						Text("총 길이")
							.font(.headline)
							.frame(width: 150, alignment: .leading)
						Text("\(log.totalMinutes)분")
							.font(.headline)
							.frame(width: 150, alignment: .leading)
					} //:HSTACK
					HStack(spacing: 20) {
						Text("평균 별점")
							.font(.headline)
							.frame(width: 150, alignment: .leading)
						Text("\(log.averageRating)")
							.font(.headline)
							.frame(width: 150, alignment: .leading)
					} //:HSTACK
				} //: VSTACK
				
				Divider()
				
				// 프로그램별 시간
				VStack(alignment: .leading, spacing: 15) {
					Text("프로그램별")
						.font(.title3)
					ForEach(log.showRanking(), id: \.title) { show in
						HStack(spacing: 20) {
							Text("\(show.rank).")
                                .frame(width: 20, alignment: .leading)
							Text(show.title)
                                .frame(width: 100, alignment: .leading)
							Spacer()
							Text("\(show.playingTime)분")
						} //:HSTACK
					} //:LOOP
					
				} //:VSTACK
				
				Divider()
				
				// 테그
                VStack(spacing: 20) {
                    HStack {
                        Text("태그")
                        Spacer()
                    } //:HSTACK
                    HStack {
                        Text(log.allTags)
                        Spacer()
                    }
                } //:VSTACK
				
				Divider()
				
				// 완독 축하
				Text(log.isAllSatisfied ? "🎉 모두 완청" : "")
				
				Spacer()
			} //:VSTACK
			.padding(30)
		} //:ZSTACK
    }//:body
}

#Preview {
    PodcastView()
}
