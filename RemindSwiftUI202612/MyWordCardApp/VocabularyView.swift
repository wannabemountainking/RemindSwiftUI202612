//
//  VocabularyView.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 12/21/26.
//

import SwiftUI


struct VocabularyView: View {
	
	@State private var wordCards: [WordCard] = []
	@State private var wordInput: String = ""
	@State private var meaningInput: String = ""
	
    var body: some View {
		ZStack {
			Color.green.opacity(0.3).ignoresSafeArea()
			
			VStack(alignment: .leading, spacing: 20) {
				VStack(alignment: .leading, spacing: 10) {
					Text("📒  단어장")
					HStack(spacing: 20) {
						Text("단어")
						TextField("", text: $wordInput)
							.textFieldStyle(.roundedBorder)
					}
					HStack(spacing: 20) {
						Text("뜻")
						TextField("", text: $meaningInput)
							.textFieldStyle(.roundedBorder)
					}
					HStack {
						Spacer()
						Button("추가") {
							addWordCard()
						}
					}
				}
				
				Divider()
				
				ScrollView {
					LazyVStack(alignment: .leading, spacing: 12) {
						ForEach(wordCards, id: \.id) {card in
							VStack(alignment: .leading) {
								HStack {
									Text(card.word)
									Spacer()
								}
								HStack {
									Text(card.meaning)
									Spacer()
								}
								HStack {
									Text("--------")
									Spacer()
								}
								
							}
							.frame(maxWidth: .infinity)
							.contentShape(Rectangle())
							.onTapGesture {
								addMarkToMeaning(card: card)
							}
						}
					}
				}
			}
			.padding(30)
		}
    }
	
	// 추가버튼 로직: textField의 값을 추가하는 로직
	// 단, textfield가 비었거나 공백일 때 wordCards에 추가 금지
	// 추가된 후에는 textField지우기
	private func addWordCard() {
		let card = WordCard(word: wordInput, meaning: meaningInput)
		guard !card.word.isEmpty && !card.meaning.isEmpty else {return}
		wordCards.append(card)
		clearTextFields()
	}
    
	// Meaning에 !를 붙이는 로직
	// -> 이건 struct 구조라서 wordCards의 index를 구해 직접 바꾸기 적용
    private func addMarkToMeaning(card: WordCard) {
        guard let index = wordCards.firstIndex(where: { $0.id == card.id }) else {return}
        wordCards[index].meaning.append("❗️")
    }
    
	// 추가 버튼을 누르면 TextField가 비워지는 로직
    private func clearTextFields() {
        wordInput = ""
        meaningInput = ""
    }
}


#Preview {
    VocabularyView()
}
