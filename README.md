# 🐾 Animal Quiz - iOS Animal Trivia App
<div align = 'center'>
<img src="https://github.com/user-attachments/assets/21421dfc-0322-40f4-8ba7-9f4e4fbd5f2a" width="200" />
<img src="https://github.com/user-attachments/assets/b35a6df8-fb81-4a0c-90aa-148db42ce949" width="200" />
<img src="https://github.com/user-attachments/assets/47073a84-edeb-4cd2-b23a-4cd483854bb6" width="200" />
</div>

## 📱 About the App
Animal Quiz is a beautifully designed and interactive iOS trivia app that tests your knowledge about animals. The app presents 10 engaging multiple-choice questions, each accompanied by smooth animations and visual feedback.

## ✨ Features
- 🎯 10 unique animal-related questions with interesting facts

- 🎨 Modern UI/UX with smooth animations and gradient backgrounds

- 📊 Score tracking system with progress display

- 🎮 Interactive gameplay with visual feedback

- 🔄 Option to restart the game upon completion

- 🎲 Dynamic generation of incorrect answer choices

## 🏗️ Architecture
The app is built using clean MVVM (Model-View-ViewModel) architecture:
```
AnimalQuiz/
├── AnimalQuizApp.swift          # App entry point
├── Models/
│   └── Question.swift           # Question data model
├── ViewModels/
│   └── QuizViewModel.swift      # Business logic and state management
├── Views/
│   ├── QuizView.swift           # Main quiz screen
│   └── AnswerButton.swift       # Custom answer button component
└── Resources/
    └── questions.json           # Question database in JSON format
```

## 🔧 Key Components
### Model (Question)
- Simple Codable data structure
- Stores question text and correct answer

### ViewModel (QuizViewModel)
- Manages app state
- Loads and parses JSON data
- Implements game logic and scoring
- Generates random answer choices
- Handles navigation flow


### View (QuizView, AnswerButton)
- Declarative UI built with SwiftUI
- Reactive bindings to ViewModel
- Custom animated components
- Handles different UI states

## 🛠️ Technologies Used
- SwiftUI - Declarative UI framework
- MVVM - Clean architecture pattern
- Codable - JSON parsing
- Custom Animations - Smooth transitions and feedback

## 📦 Installation
1. Clone the repository
2. Open AnimalQuiz.xcodeproj in Xcode 14+
3. Build and run on iOS 16.0+ simulator or device

## 📝 Requirements
- iOS 16.0+
- Xcode 14.0+
- Swift 5.7+
