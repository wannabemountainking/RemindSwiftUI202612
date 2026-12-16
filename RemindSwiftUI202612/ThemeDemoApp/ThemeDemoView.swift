//
//  ThemeDemoView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/15/26.
//

import SwiftUI

struct ThemeDemoView: View {
	
	// ReadingTheme 객체를 소유 관리하는 뷰 -> 환경 상태 변수를 하위 뷰에 넣기 위한 선언
	@State private var theme: ReadingTheme = .init()
	
    var body: some View {
		let _ = Self._printChanges()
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
		// 하위 뷰에 환경 상태 변수를 공유시키는 modifier
		.environment(theme)
    }
}

struct HeadView: View {
	
	// ThemeDemoView에서 생성한 환경 상태변수를 받아 쓰기 위한 설정
	@Environment(ReadingTheme.self) var theme: ReadingTheme
	
	var body: some View {
		let _ = Self._printChanges()
		HStack {
			Text("오늘의 글")
                .font(.title)
				.fontWeight(.semibold)
				.foregroundStyle(theme.accent.accentColor)
		}
	}
}

struct ArticleView: View {
	
	// 이 뷰는 ParagraphView들을 묶어주는 역할의 뷰로 환경 상태변수를 사용하지 않아도 됨.(반면에 @Binding 설정은 이런 감싼 구간 통로구간에도 @Binding으로 꺼내서 하위뷰로 내려줘야 함)
	var body: some View {
		let _ = Self._printChanges()
		ParagraphView(order: "첫")
		ParagraphView(order: "두")
	}
}

struct ParagraphView: View {
	
	// ThemeDemoView에서 생성한 환경 상태변수를 받아 쓰기 위한 설정
	@Environment(ReadingTheme.self) var theme: ReadingTheme
	
	let order: String
	
	var body: some View {
		let _ = Self._printChanges()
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
	
	// ThemeDemoView에서 생성한 환경 상태변수를 받아 쓰기 위한 설정(여기까지는 아직 theme을 여기서 $로 바인딩된 것은 아님.
	@Environment(ReadingTheme.self) var theme: ReadingTheme
	
	var body: some View {
		let _ = Self._printChanges()
		
		// $ 바인딩을 인자로 받는Toggle 컴포넌트 사용을 위한 바인딩화 (@Bindable)
		@Bindable var theme = theme
		
		VStack(alignment: .leading) {
			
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
