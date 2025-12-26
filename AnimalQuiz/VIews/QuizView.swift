//
//  QuizView.swift
//  AnimalQuiz
//
//  Created by Дмитрий Прохоренко on 26.12.2025.
//

import SwiftUI

import SwiftUI

struct QuizView: View {
	@EnvironmentObject var viewModel: QuizViewModel
	@State private var answerOptions: [String] = []
	
	var body: some View {
		ZStack {
			// Фон
			LinearGradient(
				gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.green.opacity(0.1)]),
				startPoint: .topLeading,
				endPoint: .bottomTrailing
			)
			.ignoresSafeArea()
			
			VStack(spacing: 20) {
				// Счетчик вопросов
				HStack {
					Spacer()
					Text(viewModel.progressText)
						.font(.title2)
						.fontWeight(.bold)
						.foregroundColor(.blue)
						.padding(.horizontal, 16)
						.padding(.vertical, 8)
						.background(
							RoundedRectangle(cornerRadius: 20)
								.fill(Color.white)
								.shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 2)
						)
				}
				.padding(.horizontal)
				.padding(.top)
				
				Spacer()
				
				// Вопрос
				Text(viewModel.currentQuestion?.question ?? "")
					.font(.system(size: 28, weight: .bold, design: .rounded))
					.multilineTextAlignment(.center)
					.padding(.horizontal, 24)
					.padding(.vertical, 40)
					.frame(maxWidth: .infinity)
					.background(
						RoundedRectangle(cornerRadius: 20)
							.fill(Color.white)
							.shadow(color: .gray.opacity(0.3), radius: 10, x: 0, y: 5)
					)
					.padding(.horizontal)
				
				Spacer()
				
				// Варианты ответов
				VStack(spacing: 16) {
					ForEach(answerOptions, id: \.self) { answer in
						AnswerButton(
							answer: answer,
							isSelected: viewModel.selectedAnswer == answer,
							isSubmitted: viewModel.isAnswerSubmitted,
							isCorrect: viewModel.isCorrectAnswer(answer)
						) {
							if !viewModel.isAnswerSubmitted {
								viewModel.selectedAnswer = answer
							}
						}
					}
				}
				.padding(.horizontal)
				
				// Кнопка "Ответить"
				Button(action: {
					viewModel.submitAnswer()
				}) {
					Text("Ответить")
						.font(.title2)
						.fontWeight(.semibold)
						.foregroundColor(.white)
						.frame(maxWidth: .infinity)
						.padding()
						.background(
							viewModel.selectedAnswer == nil ? Color.gray.opacity(0.3) : Color.blue
						)
						.cornerRadius(15)
						.shadow(color: .blue.opacity(0.3), radius: 5, x: 0, y: 3)
				}
				.disabled(viewModel.selectedAnswer == nil || viewModel.isAnswerSubmitted)
				.padding(.horizontal, 40)
				.padding(.top, 20)
				
				Spacer()
			}
			.padding(.vertical)
		}
		.onAppear {
			generateOptions()
		}
		.onChange(of: viewModel.currentQuestionIndex) { _ , _ in
			generateOptions()
		}
		.alert("Игра закончена!", isPresented: $viewModel.showAlert) {
			Button("Начать заново", action: viewModel.restartQuiz)
		} message: {
			Text("Вы ответили верно на \(viewModel.score)/\(viewModel.questions.count) вопросов")
		}
	}
	
	private func generateOptions() {
		answerOptions = viewModel.generateAnswerOptions()
	}
}
