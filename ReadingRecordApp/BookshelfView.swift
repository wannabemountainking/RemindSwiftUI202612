//
//  BookshelfView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/10/26.
//

import SwiftUI

struct BookshelfView: View {
	
	@State private var library = Library.shared
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				HeaderView()
				
				Divider()
				
				BookListView()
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
			@Bindable var lib = library
			ForEach($lib.booklist) { book in
				
				BookRowView(book: library.booklis)
			}
		}
	}
}

struct BookRowView: View {
	let book: Book
	
	var body: some View {
		HStack {
			Text(book.title)
			Spacer()
			Toggle("스위치", isOn: $book.isRead)
		}
	}
}

#Preview {
    BookshelfView()
		.environment(Library.shared)
}
