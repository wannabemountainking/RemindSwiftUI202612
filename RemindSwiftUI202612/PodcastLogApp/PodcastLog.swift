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
	
	var rating: Double? { return Double(ratingText) }
}

// 프로그램별 순위 구조체
struct Program: Identifiable {
	let id = UUID()
	let title: String
	var playingTime: Int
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
	
    var isFinishedOnly: Bool {
        get { currentShowMode == .finishedOnly }
        set {
            currentShowMode = newValue ? .finishedOnly : .all
        }
    }
	
	var finishedEpisodes: [Episode] { return episodes.filter { $0.isFinished } }
	
	var targets: [Episode] {
		switch currentShowMode {
			case .all: return episodes
			case .finishedOnly: return finishedEpisodes
		}
	}
	
	var totalMinutes: Int { return targets.reduce(0) { $0 + $1.minutes } }
	
	var averageRating: String {
		// 전체 별점합 / 정상적인 별점이 있는 episode의 갯수
		let total: Double = targets.compactMap { $0.rating }.reduce(0) { $0 + $1}
		let numberOfTargetsHavingRating = Double(targets.compactMap { $0.rating }.count)
		let meanRating = total / numberOfTargetsHavingRating
		// Double을 String으로
		let meanRatingFormatted = meanRating.formatted(.number.precision(.fractionLength(1)))
		return (meanRating != 0) ? meanRatingFormatted : "없음"
	}
	
	var allTags: String {
		Array(Set(targets.flatMap { $0.tags })).sorted(by: { $0 < $1 }).joined(separator: ", ")
	}
	
	var isAllSatisfied: Bool { targets.allSatisfy { $0.isFinished } }
	
	func showRanking() -> [(Int, Program)] {
		let programArr: [Program] = targets
			.reduce(into: [String: Int]()) { $0[$1.show, default: 0] += $1.minutes}
			.sorted { $0.value > $1.value }
			.map { Program(title: $0.key, playingTime: $0.value) }
		return Array(programArr.enumerated())
	}
	
	
}
