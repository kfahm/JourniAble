# 📘 JourniAble

**JourniAble** is an AR-based learning platform designed to help students with special educational needs (SPED) develop essential commuting skills through immersive, gamified simulations.

The system allows students to safely practice real-world scenarios (e.g., navigating transport systems) within a controlled classroom environment, reducing reliance on caregivers and improving confidence before real-world exposure.

---

## 🧩 System Architecture

JourniAble is built using a hybrid architecture:

- **Frontend:** Flutter (UI, navigation, user flows)
- **Simulation Engine:** Unity (embedded via `flutter_embed_unity`)
- **Backend (Prototype):** Firebase (Authentication + basic user data)

```
JourniAble/
├── lib/                  
├── UnityLibrary/         
├── android/              
├── firebase_options.dart 
```

---

## ⚠️ Important Build Modes

### 1. 🧪 Development Mode (Flutter Only)
- Branch: `dev`
- Unity simulation: ❌ Not supported

### 2. 🎮 Final Integration Build (Flutter + Unity)
- Branch: `final-integration-build`
- Requires:
  - Unity rebuild
  - Android tablet
  - APK build

---

## 🚀 Setup Instructions

### Clone Repository
```bash
git clone <your-repo-url>
cd JourniAble
```

---

## 🧪 Development Mode

```bash
git checkout dev
flutter pub get
flutter run
```

Supported:
- Web
- Desktop
- Emulator

---

## 🎮 Final Integration Build

```bash
git checkout final-integration-build
flutter pub get
flutter build apk --debug
```

### Unity Requirement
Unity build must be manually exported and placed into:
```
/UnityLibrary/
```

---

## 📱 Device Requirements

- Android tablet only
- Emulator not supported
- Recommended: mid/high-performance device

---

## 🔥 Firebase Setup

Firebase is pre-configured via `firebase_options.dart`.

No setup required.

---

## ⚙️ Environment

- Dart SDK: 3.9.2
- Flutter revision: d693b4b9db

---

## ⚠️ Known Limitations

- Unity only runs on real Android devices
- No real-time backend features
- Performance depends on hardware

---

## 🛠️ Troubleshooting

- Ensure UnityLibrary is properly rebuilt
- Use physical device, not emulator
- Use correct branch

---

## 📌 Summary

| Mode | Branch | Unity | Platform |
|------|--------|------|---------|
| Development | dev | ❌ | Web / Emulator |
| Final Build | final-integration-build | ✅ | Android Tablet |
