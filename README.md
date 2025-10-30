# ✅ Todo App (Flutter + Hive + BLoC)

A simple and clean Todo App built using **Flutter**, with local persistence using **Hive**, and state management using **BLoC (Cubit)**.

---

## 🚀 Features

- Add new tasks ✅
- Mark tasks as completed / uncompleted 🔄
- Delete tasks 🗑️
- Persistent local storage using **Hive** (data saved even after closing the app)
- Responsive UI using **flutter_screenutil**
- Clean architecture (Data / Logic / UI)

---

## 🧠 Tech Stack

| Layer     | What we used |
|-----------|--------------|
| Storage   | Hive / Hive Flutter |
| Logic     | Flutter Bloc (Cubit) |
| UI        | Flutter + ScreenUtil |

---

## 📁 Project Structure

```text
lib/
 └── src/
     ├── app.dart
     ├── core/
     ├── features/
     │   └── todo/
     │       ├── data/
     │       │   └── models/
     │       │       └── todo_model.dart
     │       ├── logic/
     │       │   ├── todo_cubit.dart
     │       │   └── todo_state.dart
     │       └── presentation/
     │           ├── screens/
     │           │   └── todo_home_screen.dart
     │           └── widgets/
     │               ├── todo_item.dart
     │               └── add_todo_sheet.dart
 main.dart
