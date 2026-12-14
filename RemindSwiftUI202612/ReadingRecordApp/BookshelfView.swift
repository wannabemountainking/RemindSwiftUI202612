//
//  BookshelfView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import SwiftUI


struct BookshelfView: View {
	
	// Library 상태 변수를 소유 제어하는 메인뷰로 이 값은 하위 요소에서. 환경 상태변수로 필요한 곳에서 언제든 쓸 수 있다.
    @State private var library: Library = .init()
	
    var body: some View {
		let _ = Self._printChanges()
		
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				HeaderView()
				
				Divider()
				
				BookListView()
				
				Divider()
				
				FooterView()
			}
			.padding(30)
		}
		.environment(library)
    }
}

struct HeaderView: View {
	// 메인뷰에서 주입된 환경변수 library를 환경상태변수로 꺼내 씀
	@Environment(Library.self) var library
	
	var body: some View {
		let _ = Self._printChanges()
		
		HStack(spacing: 15) {
			Text("📚")
			Text("읽은 책  \(library.booklist.count - library.visibleBooks.count) / \(library.booklist.count)권")
			Spacer()
		}
	}
}

struct BookListView: View {
	// 메인뷰에서 주입된 환경변수 library를 환경상태변수로 꺼내 씀
	@Environment(Library.self) private var library
	
	var body: some View {
		let _ = Self._printChanges()
		
		VStack(alignment: .leading, spacing: 15) {
			ForEach(library.hidesRead()) { book in
				BookRowView(book: book)
			}
		}
	}
}

struct BookRowView: View {
	// 각각의 책항목은 book을 @Bindable로 받아서 여기서 값을 변경할 수 있다. (변경 속성은 isRead) -> book만 변경하므로 굳이 전체 Library를 환경상태변수로 꺼낼 필요가 없음
	// 여기서는 Toggle 컴포넌트가 @Bindinb<Bool> 을 인자로 요구하기 때문에 반드시 @Bindable로 만들어줘야 함.
	@Bindable var book: Book
	
	var body: some View {
		let _ = Self._printChanges()
		
		HStack {
			Text(book.title)
			Spacer()
			Toggle("", isOn: $book.isRead)
		}
	}
}

struct FooterView: View {
	// @Binding을 쓸 경우 이 뷰에서도 해당변수를 @Binding 해줘야 하나(실제로 여기는 해당 변수의 값변화 없지만) 환경상태변수를 쓰면 필요한 곳에서 각각 쓸 수 있음
	var body: some View {
		let _ = Self._printChanges()
		
		FilterView()
		ResetView()
	}
}

struct FilterView: View {
	// 메인뷰에서 주입된 환경변수 library를 환경상태변수로 꺼내 씀
	@Environment(Library.self) var library
	
	var body: some View {
		let _ = Self._printChanges()
		
//		// Button으로 library.listMode 상태만 확인, 변경하여 가독성있는 코드 작성
//		Button("읽은 책 숨기기") {
//			library.listMode = .showUnreadOnly
//		}
		
		// 환경상태변수 library를 @Bindable로 하여 Toggle컴포넌트 사용.
		@Bindable var library = library
		
		Toggle("읽은 책 숨기기", isOn: $library.unreadOnly)
		
	}
}

struct ResetView: View {
	// 메인뷰에서 주입된 환경변수 library를 환경상태변수로 꺼내 씀
	@Environment(Library.self) var library: Library
	
	var body: some View {
		let _ = Self._printChanges()
		Button("모두 안 읽음으로") {
			library.markAllUnread()
		}
	}
}

#Preview {
	// Library 상태 변경 변수를 주입한다. -> 이제 하위 뷰는 환경 상태변수로 꺼내서 쓸 수 있음
    BookshelfView()
}
