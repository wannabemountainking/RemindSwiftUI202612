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
            Color.white.ignoresSafeArea()
			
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
                            // TODO: 빈칸 입력시 추가 안되게 하기
							addWordCard(
								word: wordInput,
								meaning: meaningInput
							)
                            clearTextFields()
						}
					}
				}
				
				Divider()
				
                List {
                    ForEach(wordCards, id: \.id) { card in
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
                        .buttonStyle(.plain)
                        .frame(maxWidth: .infinity)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            addMarkToMeaning(card: card)
                        }
                    }
                }
			}
			.padding(30)
		}
    }
	
	private func addWordCard(word: String, meaning: String) {
		let card = WordCard(word: wordInput, meaning: meaningInput)
		wordCards.append(card)
	}
    
    private func addMarkToMeaning(card: WordCard) {
        guard let index = wordCards.firstIndex(where: { $0.id == card.id }) else {return}
        wordCards[index].meaning.append("❗️")
    }
    
    private func clearTextFields() {
        wordInput = ""
        meaningInput = ""
    }
}

#Preview {
    VocabularyView()
}
