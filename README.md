# 🧠 QuizMaster - Flutter Quiz App

![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)
![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)

QuizMaster is a colorful, interactive Flutter quiz app that tests your knowledge about Flutter and Dart!  
It features smooth animations, gradient backgrounds, instant feedback on answers, and a results page that shows your performance and review of each question.

---

## 🚀 Features

- 🏁 **Start Screen** with animated gradient background and fade transitions  
- ❓ **Dynamic Quiz System** with randomized options  
- 🧮 **Progress Bar** showing quiz completion percentage  
- ⚡ **Instant Feedback** (correct = green, wrong = red)  
- 📊 **Result Summary Page** with score and review list  
- 🔁 **Restart Quiz** option for replay  
- 🌈 **Smooth UI** using Material 3 and gradient themes  

---

## 📸 Screenshots

### 🏠 Start Screen
<img src="assets/screenshots/start.png" width="300" alt="Start Screen">

### ❓ Quiz Screen
<img src="assets/screenshots/quiz.png" width="300" alt="Quiz Screen">

### 🏁 Result Screen
<img src="assets/screenshots/result.png" width="300" alt="Result Screen">


---

## 🧰 Tech Stack

- **Framework:** Flutter  
- **Language:** Dart  
- **UI:** Material Design 3  
- **State Management:** setState (Simple Stateful Widgets)  
- **Animations:** Tween + FadeTransition  

---

## 🖼️ Screenshots

| Start Screen | Quiz Screen | Result Screen |
|:-------------:|:------------:|:--------------:|
| ![Start Screen](./assets/start.png) | ![Quiz Screen](./assets/quiz.png) | ![Result Screen](./assets/result.png) |

*(Add screenshots in your `assets/` folder and adjust the paths above)*

---

## 📦 Installation & Run

1. **Clone this repository**
   ```bash
   git clone https://github.com/<your-username>/QuizMaster.git
   cd QuizMaster
2. **Install dependencies**

    ```bash
    flutter pub get
    
3. **Run the app**

    ```bash
    flutter run

## 🧩 Folder Structure


QuizMaster/
├── lib/
│   ├── main.dart          # Entry point of the app
│   ├── start_screen.dart  # Animated start screen
│   ├── quiz_screen.dart   # Handles quiz logic
│   ├── result_screen.dart # Displays score & review
├── assets/
│   ├── start.png
│   ├── quiz.png
│   └── result.png
├── pubspec.yaml
└── README.md


## 💡 Future Enhancements
Here are a few ideas to make the app even more impressive:

🧠 Add multiple categories (Flutter, Python, Java, etc.)

🗃️ Store quiz data in Firebase or local storage

🌍 Fetch questions from an API (Open Trivia DB)

🎵 Add sound effects and animations

🏆 Save high scores with player profiles

🧑‍💻 Developer
Alaric Sequeira

📜 License
This project is open source and available under the MIT License.