//
//  AnswerButton.swift
//  AnimalQuiz
//
//  Created by Дмитрий Прохоренко on 26.12.2025.
//

import SwiftUI

struct AnswerButton: View {
	let answer: String
	let isSelected: Bool
	let isSubmitted: Bool
	let isCorrect: Bool
	let action: () -> Void
	
	@State private var scale: CGFloat = 1.0
	
	var body: some View {
		Button(action: action) {
			Text(answer)
				.font(.title3)
				.fontWeight(.medium)
				.multilineTextAlignment(.center)
				.foregroundColor(textColor)
				.frame(maxWidth: .infinity)
				.padding()
				.background(
					RoundedRectangle(cornerRadius: 15)
						.stroke(borderColor, lineWidth: borderWidth)
						.background(backgroundColor.cornerRadius(15))
				)
		}
		.scaleEffect(scale)
		.animation(.spring(response: 0.3, dampingFraction: 0.6), value: scale)
		.onChange(of: isSelected) { _ , selected in
			if selected {
				scale = 1.05
			} else {
				scale = 1.0
			}
		}
		.onChange(of: isSubmitted) { _ , submitted in
			if submitted {
				withAnimation(.easeInOut(duration: 0.5)) {
					scale = 1.0
				}
			}
		}
	}
	
	private var borderColor: Color {
		if isSubmitted {
			if isCorrect {
				return Color.green
			} else if isSelected && !isCorrect {
				return Color.red
			} else {
				return Color.gray.opacity(0.3)
			}
		} else {
			return isSelected ? Color.blue : Color.gray.opacity(0.3)
		}
	}
	
	private var backgroundColor: Color {
		if isSubmitted {
			if isCorrect {
				return Color.green.opacity(0.1)
			} else if isSelected && !isCorrect {
				return Color.red.opacity(0.1)
			} else {
				return Color.clear
			}
		} else {
			return isSelected ? Color.blue.opacity(0.1) : Color.clear
		}
	}
	
	private var textColor: Color {
		if isSubmitted {
			if isCorrect {
				return Color.green
			} else if isSelected && !isCorrect {
				return Color.red
			} else {
				return Color.gray
			}
		} else {
			return Color.primary
		}
	}
	
	private var borderWidth: CGFloat {
		if isSubmitted {
			return 2
		} else {
			return isSelected ? 3 : 2
		}
	}
}
