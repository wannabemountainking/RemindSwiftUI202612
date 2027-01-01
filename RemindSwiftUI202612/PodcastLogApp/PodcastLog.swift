//
//  PodcastLog.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 1/1/27.
//

import Foundation


enum ShowMode {
	case all
	case finishedOnly
	
	var condition: (Episode) -> Bool {
		switch self {
		case .all:
			return { episode in return true }
		case .finishedOnly:
			return { episode in return episode.isFinished }
		}
	}
}

// 구조체 Episode: 팟케스트 개별 영상 관련 내용
struct Episode: Identifiable {
	let id = UUID()
	let show: String
	let title: String
	let minutes: Int
	let tags: [String]
	let ratingText: String
	let isFinished: Bool
	
	var rating: Int? { return Int(ratingText) }
}

// 구조체 PodcaseLog: 팟케스트의 Episode, 각 통계수치 등을 생성하고 처리
struct PodcastLog {
	
	var episodes: [Episode] = [
		Episode(show: "과학한입", title: "블랙홀", minutes: 35, tags: ["과학", "우주"], ratingText: "5", isFinished: true),
			Episode(show: "역사산책", title: "실크로드", minutes: 50, tags: ["역사", "여행"], ratingText: "4", isFinished: true),
			Episode(show: "과학한입", title: "꿀벌의 춤", minutes: 20, tags: ["과학", "자연"], ratingText: "좋음", isFinished: true),
			Episode(show: "역사산책", title: "활자 이야기", minutes: 25, tags: ["역사"], ratingText: "", isFinished: false),
			Episode(show: "밤의서재", title: "첫 문장", minutes: 40, tags: ["책"], ratingText: "3", isFinished: false),
			Episode(show: "밤의서재", title: "여행 가방", minutes: 10, tags: ["여행"], ratingText: "4", isFinished: true)
	]
	
	var currentShowMode: ShowMode = .all
	
	func selectEpisodes(episode: Episode, condition: (Episode) -> Bool) -> [Episode] {
		if condition(episode) {
			return episodes.filter(condition)
		} else {
			return episodes
		}
	}
	
	var totalLength: Int {
		return episodes.filter { $0.isFinished }.reduce(0) { $0 + $1.minutes }
	}
	
	
}
