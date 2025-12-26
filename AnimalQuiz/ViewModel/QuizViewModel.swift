//
//  QuizViewModel.swift
//  AnimalQuiz
//
//  Created by Дмитрий Прохоренко on 26.12.2025.
//

import SwiftUI
import Combine

class QuizViewModel: ObservableObject {
	@Published var questions: [Question] = []
	@Published var currentQuestionIndex = 0
	@Published var selectedAnswer: String?
	@Published var showResult = false
	@Published var score = 0
	@Published var isAnswerSubmitted = false
	@Published var showAlert = false
	@Published var allPossibleAnswers: [String] = []
	
	// Список всех возможных животных для генерации случайных ответов
	private let animalList = [
		"Лев", "Тигр", "Слон", "Жираф", "Зебра", "Кенгуру", "Панда", "Лиса",
		"Волк", "Заяц", "Медведь", "Обезьяна", "Крокодил", "Черепаха",
		"Пингвин", "Дельфин", "Кит", "Акула", "Орел", "Сова", "Попугай",
		"Змея", "Ящерица", "Лягушка", "Бабочка", "Пчела", "Муравей",
		"Белка", "Еж", "Носорог", "Бегемот", "Жираф", "Верблюд"
	]
	
	init() {
		loadQuestions()
		generateAllPossibleAnswers()
	}
	
	// Загрузка вопросов из JSON
	private func loadQuestions() {
		guard let url = Bundle.main.url(forResource: "questions", withExtension: "json"),
			  let data = try? Data(contentsOf: url) else {
			print("Failed to load questions.json")
			return
		}
		
		do {
			questions = try JSONDecoder().decode([Question].self, from: data)
			questions.shuffle()
		} catch {
			print("Error decoding questions: \(error)")
		}
	}
	
	// Генерация всех возможных ответов
	private func generateAllPossibleAnswers() {
		allPossibleAnswers = animalList.shuffled()
	}
	
	// Генерация вариантов ответов для текущего вопроса
	func generateAnswerOptions() -> [String] {
		guard currentQuestionIndex < questions.count else { return [] }
		
		let correctAnswer = questions[currentQuestionIndex].answer
		var options = [correctAnswer]
		
		// Добавляем 3 случайных неправильных ответа
		let wrongAnswers = allPossibleAnswers
			.filter { $0 != correctAnswer }
			.prefix(3)
		
		options.append(contentsOf: wrongAnswers)
		return options.shuffled()
	}
	
	// Проверка ответа
	func submitAnswer() {
		guard let selected = selectedAnswer else { return }
		
		isAnswerSubmitted = true
		let correctAnswer = questions[currentQuestionIndex].answer
		
		if selected == correctAnswer {
			score += 1
		}
		
		// Если это последний вопрос
		if currentQuestionIndex == questions.count - 1 {
			DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
				self.showAlert = true
			}
		} else {
			// Переход к следующему вопросу через delay
			DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
				self.nextQuestion()
			}
		}
	}
	
	// Переход к следующему вопросу
	func nextQuestion() {
		currentQuestionIndex += 1
		selectedAnswer = nil
		isAnswerSubmitted = false
	}
	
	// Начать заново
	func restartQuiz() {
		currentQuestionIndex = 0
		score = 0
		selectedAnswer = nil
		isAnswerSubmitted = false
		showAlert = false
		questions.shuffle()
	}
	
	// Текущий вопрос
	var currentQuestion: Question? {
		guard currentQuestionIndex < questions.count else { return nil }
		return questions[currentQuestionIndex]
	}
	
	// Прогресс
	var progressText: String {
		"\(currentQuestionIndex + 1)/\(questions.count)"
	}
	
	// Проверка, является ли ответ правильным
	func isCorrectAnswer(_ answer: String) -> Bool {
		answer == currentQuestion?.answer
	}
}
