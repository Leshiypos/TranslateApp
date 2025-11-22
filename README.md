# 📱 TranslateApp — Personal Vocabulary & Links Organizer

TranslateApp is a lightweight iOS application built with **SwiftUI**, **Realm**, and a minimal MVVM state structure.  
It helps you collect new words, practice translations, and store useful links — all in a clean, fast local app.

---

## 🚀 Features

### 📘 Word List  
- View all saved words in a scrollable list  
- Expand items to show descriptions  
- Swipe-to-delete with haptic feedback  
- Real-time updates via Realm

### ➕ Add New Word  
- Add:
  - Word  
  - Translation  
  - Optional description  
- Empty-field validation  
- Smooth slide-up modal interface

### 🎲 Random Word Practice  
- Flashcard-style vocabulary practice  
- Tap to reveal translation  
- “Next” button to load a new word

### 🔗 Links Manager  
- Save URL links with titles  
- Simple, minimalistic interface  
- Delete links

### 🧭 Tab Navigation  
Three main app sections via `TabView`:

1. **List** — your vocabulary collection  
2. **Words** — random practice  
3. **Links** — saved URLs  

---

## 🛠 Tech Stack

### **SwiftUI**
- Modern UI components  
- Animations  
- Custom overlays and modal sheets  
- Dynamic lists  
- Reusable UI components

### **RealmSwift**
- Persistent local storage  
- Auto-updating collections (`ObservedResults`)  
- Minimal setup, no API required

### **Architecture**
- MVVM-inspired structure  
- ObservableObject view models  
- `EnvironmentObject` for shared UI state  
- Lightweight, easy to extend

---

## 📂 Project Structure

```
TranslateAppApp.swift
ContentView.swift
 ├── ListView.swift
 │     └── AddNewWordView.swift
 ├── RandomWordView.swift
 └── LinksView.swift
       └── AddNewLinkView.swift
```

---

## 🔧 Requirements

- **iOS 16+**
- **Xcode 15+**
- **Swift 5.8+**
- RealmSwift installed via SPM

---

## ▶️ How to Run

1. Clone the repository  
2. Open the project in Xcode  
3. Run on simulator or real device  
4. The app stores everything locally (Realm), no backend required  

---

## 📌 Ideas for Future Updates

- Word categories / tagging  
- Sorting and filtering  
- Cloud sync (iCloud, Firebase, Supabase)  
- Link previews with metadata  
- Dark mode design  
- Statistics for vocabulary progress  

---

## 🧑‍💻 Author

Developed by **Valentin**  
2025
