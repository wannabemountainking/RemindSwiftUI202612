//
//  PodcastLog.swift
//  RemindSwiftUI202612
//
//  Created by YoonieMac on 1/1/27.
//

import Foundation

/*
 View에서 계산을 하면 파일을 이동하면서 복잡해 지므로 Model에서 가급적 모든 연산 로직을 계산하고 함수, 계산속성 리턴값을 그대로 View에 가져가 쓰는 방향의 코드
 */

// 다 들은 것 등의 배열을 다시 분류해야 할때 enum 사용 -> 경우의 수 2개는 Bool이 나을 수 있음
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
	
    //ratingText로 연산을 위해 Double로 미리 변환. 옵셔널은 "", "좋음" 등 변칙적인 값을 nil로 변환함
	var rating: Double? { return Double(ratingText) }
}

// 프로그램별 순위 구조체(프로그램별 통계 자료 관련)
struct Program: Identifiable {
	let id = UUID()
    let title: String
    var playingTime: Int
}

// 구조체 PodcaseLog: 팟케스트의 Episode, 각 통계수치 등을 생성하고 처리
struct PodcastLog {
	
    /*
     리턴값
     1. currentShowMode: 현재 다 들은 것 배열인지 전체 배열인지 enum 값으로 구분 -> 구조체 안에서만 저장함
     2. episodes: 전체 에피소드 배열
     3. finishedEpisode: 다 들은 episode 배열
     4. targets: 조건에 따라 episodes 와 finishedEpisodes를 리턴하는 실제 적용할 Episode 배열
     5. isFinishedOnly: View에서 currentShowMode를 간접적으로 스위치해주는 get set 계산 속성(Binding을 가능하게 함) -> 이 로직에 대해서는 연습 필요
     6. totalMinutes: targets 에 따른 episode들의 playingTime 총합
     7. averageRating: target들의 평균 별점을 Double로 계산하고 이를 조건에 맞게 String으로 변환 리턴
     7. allTags: target들의 태그들 모음으로 중복 제외시키고(Set 사용), [[String]] 배열을 flatMap으로 펼쳐주는 역할. 그리고 이 배열을 .joined(separator: ", ")로 문자열 리턴
     8. isAllSatisfied: target 배열이 바뀔 때마다 모든 배열을 다 들었는지 확인하고 Bool을 리턴하는 계산 속성
     9. showRanking: 프로그램 별 playingTime을 ForEach로 보여주기 위한 배열.
        리턴: [(rank: Int, program: Program)]
     */
    
	var episodes: [Episode] = [
		Episode(show: "과학한입", title: "블랙홀", minutes: 35, tags: ["과학", "우주"], ratingText: "5", isFinished: true),
			Episode(show: "역사산책", title: "실크로드", minutes: 50, tags: ["역사", "여행"], ratingText: "4", isFinished: true),
			Episode(show: "과학한입", title: "꿀벌의 춤", minutes: 20, tags: ["과학", "자연"], ratingText: "좋음", isFinished: true),
			Episode(show: "역사산책", title: "활자 이야기", minutes: 25, tags: ["역사"], ratingText: "", isFinished: false),
			Episode(show: "밤의서재", title: "첫 문장", minutes: 40, tags: ["책"], ratingText: "3", isFinished: false),
			Episode(show: "밤의서재", title: "여행 가방", minutes: 10, tags: ["여행"], ratingText: "4", isFinished: true)
	]
	
	private var currentShowMode: ShowMode = .all
	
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
	
    func showRanking() -> [(rank: Int, program: Program)] {
        
        // 1. episodes에서 show와 minutes(합산)로 각각 key와 value로 딕셔너리를 만든다
        // 2. 딕셔너리를 튜플 배열 바꾸어 minutes 크기순으로 정렬한다
        // 3. 튜플 배열의 값으로 Program 구조체의 속성을 채운다
        let programs: [Program] = targets
			.reduce(into: [String: Int]()) { $0[$1.show, default: 0] += $1.minutes}
            .sorted { $0.value > $1.value }
            .map { Program(title: $0.key, playingTime: $0.value) }
        return  Array(zip(1..., programs).map { (rank: $0.0, program: $0.1) })
	}
	
	
}
