//
//  Question.swift
//  AnimalQuiz
//
//  Created by Дмитрий Прохоренко on 26.12.2025.
//

import Foundation

struct Question: Codable, Identifiable {
	let id = UUID()
	let question: String
	let answer: String
	
	enum CodingKeys: String, CodingKey {
		case question, answer
	}
}

struct QuizResult {
	let correctAnswers: Int
	let totalQuestions: Int
}
