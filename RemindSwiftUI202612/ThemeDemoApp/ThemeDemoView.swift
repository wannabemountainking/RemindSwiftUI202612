//
//  ThemeDemoView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/15/26.
//

import SwiftUI

struct ThemeDemoView: View {
	
	@State private var theme: ReadingTheme = .init()
	
    var body: some View {
        
		ZStack {
			Color.pink.opacity(0.1).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				HeadView()
				
				Divider()
				
				ArticleView()
				
				Divider()
				
				ThemeControlsView()
                
                Spacer()
			}
			.padding(30)
		}
		.environment(theme)
    }
}

struct HeadView: View {
	
	@Environment(ReadingTheme.self) var theme: ReadingTheme
	
	var body: some View {
		HStack {
			Text("오늘의 글")
                .font(.title)
				.fontWeight(.semibold)
				.foregroundStyle(theme.accent.accentColor)
		}
	}
}

struct ArticleView: View {
	
	var body: some View {
		ParagraphView(order: "첫")
		ParagraphView(order: "두")
	}
}

struct ParagraphView: View {
	
	@Environment(ReadingTheme.self) var theme: ReadingTheme
	
	let order: String
	
	var body: some View {
		HStack {
			Text("●")
				.foregroundStyle(theme.accent.accentColor)
			Text("\(order) 번째 문단입니다 ...")
		}
		.font(theme.isLargeText ? .title3 : .body)
		.padding(.horizontal, 20)
	}
}

struct ThemeControlsView: View {
	@Environment(ReadingTheme.self) var theme: ReadingTheme
	
	var body: some View {
		VStack(alignment: .leading) {
			@Bindable var theme = theme
			
			HStack(spacing: 60) {
				Text("강조 색")
				ForEach(AccentChoice.allCases, id: \.self) { accent in
					Button(accent.desc) {
						theme.accent = accent
					}
                    .fontWeight(theme.accent.desc == accent.desc ? .bold : .regular)
				}
			}
			.padding(.vertical, 1)
			
			Toggle("큰 글씨", isOn: $theme.isLargeText)
		}
	}
}


#Preview {
    ThemeDemoView()
}
