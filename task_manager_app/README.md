# 📱 Task Manager App (Flutter + Back4App)

## 🚀 Project Overview

This is a Flutter-based Task Manager application that uses Back4App (Parse Server) as a Backend-as-a-Service (BaaS). The app allows users to register, log in, and manage their tasks with full CRUD functionality.

---

## 🎯 Features

* User Authentication (Signup & Login)
* Create Tasks
* Read Tasks
* Update Tasks
* Delete Tasks
* User-specific data (each user sees only their tasks)
* Secure Logout


---

## 🛠️ Tech Stack

* **Frontend:** Flutter (Dart)
* **Backend:** Back4App (Parse Server)
* **Database:** Back4App Cloud Database
* **Version Control:** Git & GitHub

---

## 🧠 Architecture

Flutter UI → Service Layer → Parse SDK → Back4App Cloud Database

---

## 🔄 App Flow

1. User Signup/Login
2. Session stored using Parse
3. User creates tasks
4. Tasks are stored with user reference
5. Only logged-in user's tasks are fetched
6. User can update/delete tasks
7. Logout clears session

---
## ⚙️ Setup Instructions

1. Clone the repository
2. Run:

   ```bash
   flutter pub get
   ```
3. Add your Back4App keys in `main.dart`
4. Run:

   ```bash
   flutter run
   ```

---






