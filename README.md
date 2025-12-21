# Rumour — Anonymous Room-Code Chat App

Rumour is a **Flutter + Firebase Cloud Firestore** based anonymous chat application where users join rooms using short room codes and chat with **room-scoped anonymous identities**.

The app is built with **Clean Architecture**, **feature-first modularization**, and **offline-first Firestore design**.

---

## 📱 Demo

🎥 **Demo Video**  
👉 https://drive.google.com/file/d/1OySedqfNaziyf59HfAUQ6Gi7XYZC8ZVw/view?usp=sharing

📦 **APK Download**  
👉 https://drive.google.com/file/d/1hsX3mpxuj43uVbyKhKn3WYc1bic2imOm/view?usp=sharing

---

## ✨ Key Features

- Anonymous chat using room codes
- Random user identity per room (via `https://randomuser.me/api/`)
- Identity persists locally per room
- Real-time messaging
- Paginated chat history
- Offline persistence using Firestore cache
- State-machine driven UI
- Pixel-perfect UI from Figma

---

## 🧱 Architecture Overview

The project follows **Clean Architecture** with strict separation of concerns.
```
Presentation (UI + StateMachine)
↓
Domain (Business rules, entities, use cases)
↓
Data (Firestore, DTOs, repositories)
```
---

### Architectural Principles

- UI never talks to Firestore directly
- Domain layer is framework-agnostic
- Data layer owns infrastructure logic
- Each feature is isolated and independently scalable

---

## 📂 Codebase Structure

```text
lib/
├── core
│   ├── injection
│   │   └── injection.dart
│   ├── navigation
│   │   ├── app_router.dart
│   │   └── app_screen.dart
│   ├── network
│   │   ├── api_client.dart
│   │   ├── api_exception.dart
│   │   └── api_result.dart
│   ├── preferences
│   │   └── app_preferences.dart
│   └── theme
│       ├── app_theme.dart
│       ├── colors.dart
│       └── text_styles.dart
│
├── feature
│   ├── chat_room
│   │   ├── data
│   │   │   ├── datasource
│   │   │   │   └── chat_firestore_datasource.dart
│   │   │   ├── dto
│   │   │   │   └── chat_message_model.dart
│   │   │   └── repository
│   │   │       └── chat_repository_impl.dart
│   │   ├── domain
│   │   │   ├── model
│   │   │   │   ├── chat_message.dart
│   │   │   │   └── chat_page.dart
│   │   │   └── repository
│   │   │       └── chat_repository.dart
│   │   └── view
│   │       ├── statemachine
│   │       │   ├── chat_room_analytics_handler.dart
│   │       │   ├── chat_room_event.dart
│   │       │   ├── chat_room_side_effect.dart
│   │       │   ├── chat_room_state.dart
│   │       │   └── chat_room_view.dart
│   │       └── widget
│   │           └── anonymous_identity_view.dart
│
│   └── room_access
│       ├── data
│       │   ├── dto
│       │   │   ├── local_user_identity_dto.dart
│       │   │   └── user_identity_dto.dart
│       │   ├── mapper
│       │   │   └── user_identity_mapper.dart
│       │   └── repository
│       │       └── user_repository_impl.dart
│       ├── domain
│       │   ├── model
│       │   │   ├── resolve_user_identity_model.dart
│       │   │   └── user_identity.dart
│       │   ├── repository
│       │   │   └── user_repository.dart
│       │   └── usecase
│       │       └── resolve_user_identity_usecase.dart
│       └── view
│           └── statemachine
│               ├── room_access_analytics_handler.dart
│               ├── room_access_event.dart
│               ├── room_access_side_effect.dart
│               ├── room_access_state.dart
│               └── room_access_view.dart
│
├── utils
│   └── date_time_utils.dart
│
└── main.dart
```
---
## 🔥 Firebase Cloud Firestore Structure
```text
rooms (collection)
 └── {roomCode} (document)
      ├── roomCode: string
      ├── createdAt: timestamp
      ├── updatedAt: timestamp
      └── messages (subcollection)
           └── {messageId} (document)
                ├── text: string
                ├── userId: string
                ├── userName: string
                ├── avatarUrl: string
                └── createdAt: timestamp
```
---
## 🧠 State Management

- The app uses a State Machine–based clean architecture.

- Explicit event-driven logic

- Predictable transitions

- Easier debugging

- Works naturally with async & realtime streams

---

## 📜 Pagination Strategy
- Past Messages (Pagination)

- Firestore .get()

- Ordered by createdAt DESC

- Cursor-based pagination

- New Messages (Realtime)

- Firestore .snapshots()

- limit(1)

- Only listens to newest message

- This prevents duplicates, scroll jumps, and cache issues.

---

## 📡 Offline Behavior

- Firestore automatically provides:

- Local caching of loaded messages

- Offline reads

- Offline writes (queued & synced later)

- Seamless reconnect behavior