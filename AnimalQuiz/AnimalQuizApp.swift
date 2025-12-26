//
//  AnimalQuizApp.swift
//  AnimalQuiz
//
//  Created by Дмитрий Прохоренко on 26.12.2025.
//

import SwiftUI

@main
struct AnimalQuizApp: App {
	var body: some Scene {
		WindowGroup {
			QuizView()
				.environmentObject(QuizViewModel())
		}
	}
}
