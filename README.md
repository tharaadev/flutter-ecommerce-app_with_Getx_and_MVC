# 🛍️ Flutter E-Commerce Application

A modern E-Commerce mobile application built with **Flutter and Dart**, featuring Firebase integration, offline data persistence, native Android security integration, and real-time communication using WebSockets.

The project focuses on clean code, reusable UI components, MVC architecture, and efficient state management.

---

## 📱 Screenshots

### splah screen

![Splash Screen](screenshots/splash.png)(screenshots/splash_2.png)

### Home Screen

![Home Screen](screenshots/home.png)

### Product Details

![Product Details](screenshots/details.png)

### Login Screen

![Login Screen](screenshots/login.jpg)

### register Screen

![register Screen](screenshots/register.jpg)

---

## ✨ Features

### 🔐 Authentication & User Management

- User registration and login.
- Firebase Authentication integration.
- User data management with Cloud Firestore.

### 🛒 Product Management

- Browse available products.
- View detailed product information.
- Manage favorite products.
- Interactive product details and shopping UI.

### 💾 Offline Data Persistence

- Local database using SQLite (sqflite).
- Save registration form data when offline.
- Update existing local records.
- Restore saved data when reopening the application.
- Synchronize local data when internet connectivity is restored.

### ⚡ Real-Time Price Updates

- WebSocket server implemented using Dart.
- WebSocket server running on port `8080`.
- Automatic price updates every 4 seconds.
- Random price generation between `$50` and `$120`.
- Timestamp included with every price update.
- Flutter WebSocket client for real-time communication.

### 🔔 Push Notifications

- Firebase Cloud Messaging (FCM).
- FCM token management.
- Cloud Firestore integration.
- Notification handling and navigation.

### 🛡️ Native Android Integration

- Kotlin integration with Flutter.
- MethodChannel communication.
- Root detection and device security checks.
- Restrict payment operations on rooted devices.

### 📡 Connectivity Management

- Internet connectivity monitoring.
- Offline and online state handling.
- Support for local data persistence.

---

## 🧰 Tech Stack

| Technology               | Usage                                   |
| ------------------------ | --------------------------------------- |
| Flutter                  | Cross-platform mobile development       |
| Dart                     | Programming language                    |
| GetX                     | State management & dependency injection |
| Firebase Authentication  | Authentication                          |
| Cloud Firestore          | Cloud database                          |
| Firebase Cloud Messaging | Push notifications                      |
| SQLite / sqflite         | Local database                          |
| WebSocket                | Real-time communication                 |
| Kotlin                   | Native Android integration              |
| MethodChannel            | Flutter-Native communication            |
| Git & GitHub             | Version control                         |

---

## 🏗️ Architecture

The project follows **MVC (Model-View-Controller)** principles to maintain separation of concerns and improve code maintainability.

- **Models:** Represent application data and data structures.
- **Views:** Handle UI rendering and user interactions.
- **Controllers:** Manage application logic and state.
- **Services:** Handle Firebase, WebSocket, local database, and external integrations.

### Key Development Practices

- Separation of concerns.
- Reusable widgets.
- Dependency injection using GetX.
- Organized project structure.
- Maintainable and readable code.

---

## 📂 Project Structure

```text
lib/
│
├── controllers/
├── models/
├── views/
│   ├── screens/
│   └── widgets/
│
├── services/
├── core/
│   ├── constant/
│   ├── route/
│   └── services/
│
├── initial_pinding.dart
└── main.dart

websocket_server/
│
├── bin/
└── pubspec.yaml

android/
│
└── app/
    └── src/
        └── main/
            └── kotlin/
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio
- Firebase project configuration

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/flutter-ecommerce-app.git
```

### 2. Navigate to the Project

```bash
cd flutter-ecommerce-app
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Configure Firebase

Configure your own Firebase project and add the required platform configuration files.

### 5. Run the Application

```bash
flutter run
```

---

## ⚡ Running the WebSocket Server

Open a separate terminal:

### 1. Navigate to the Server Directory

```bash
cd websocket_server
```

### 2. Install Dependencies

```bash
dart pub get
```

### 3. Start the Server

```bash
dart run
```

The server listens on port `8080`.

**Note:** Configure the WebSocket URL according to your testing environment. For Android Emulator, use `10.0.2.2` to access the host machine.

---

## 🎯 Project Objectives

This project was developed as part of advanced Flutter training to gain practical experience in:

- Advanced Flutter development.
- State management with GetX.
- MVC architecture.
- Firebase services integration.
- Offline-first application development.
- Native Android integration.
- Real-time communication using WebSockets.
- Application security and maintainability.

---

## 👩‍💻 Author

**Tharaa Ibrahim**

Flutter Developer
