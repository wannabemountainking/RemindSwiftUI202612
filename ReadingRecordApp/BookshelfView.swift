//
//  BookshelfView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import SwiftUI


struct BookshelfView: View {
	
    @State private var library: Library = .init()
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				HeaderView()
				
				Divider()
				
				BookListView()
				
				FooterView()
			}
			.padding(30)
		}
    }
}

struct HeaderView: View {
	
	@Environment(Library.self) var library
	
	var body: some View {
		HStack(spacing: 15) {
			Text("📚")
			Text("읽은 책  \(library.booksRead.count) / \(library.booklist.count)권")
			Spacer()
		}
	}
}

struct BookListView: View {
	@Environment(Library.self) private var library
	
	var body: some View {
		VStack(alignment: .leading, spacing: 15) {
			ForEach(library.hidingBooksRead()) { book in
				BookRowView(book: book)
			}
		}
	}
}

struct BookRowView: View {
	
	@Bindable var book: Book
	
	var body: some View {
		HStack {
			Text(book.title)
			Spacer()
			Toggle("", isOn: $book.isRead)
		}
	}
}

struct FooterView: View {
	
	var body: some View {
		FilterView()
		ResetView()
	}
}

struct FilterView: View {
	
	@Environment(Library.self) var library: Library
	
	var body: some View {
		Button("읽은 책 숨기기") {
			library.hideBookRead()
		}
	}
}

struct ResetView: View {
	
	@Environment(Library.self) var library: Library
	
	var body: some View {
		
	}
}

#Preview {
    BookshelfView()
		.environment(Library.shared)
}
