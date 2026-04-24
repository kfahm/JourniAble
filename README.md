📘 JourniAble

JourniAble is an AR-based learning platform designed to help students with special educational needs (SPED) develop essential commuting skills through immersive, gamified simulations.

The system allows students to safely practice real-world scenarios (e.g., navigating transport systems) within a controlled classroom environment, reducing reliance on caregivers and improving confidence before real-world exposure.

🧩 System Architecture

JourniAble is built using a hybrid architecture:

Frontend: Flutter (UI, navigation, user flows)
Simulation Engine: Unity (embedded via flutter_embed_unity)
Backend (Prototype): Firebase (Authentication + basic user data)
JourniAble/
├── lib/                  # Flutter application code
├── UnityLibrary/         # Unity exported module (required for final build)
├── android/              # Android build configuration
├── firebase_options.dart # Firebase configuration
⚠️ Important Build Modes

There are TWO ways to run this project, depending on your goal:

1. 🧪 Development Mode (Flutter Only)
Branch: dev
Used for: UI testing, navigation, general app flow
Unity simulation: ❌ Not supported
2. 🎮 Final Integration Build (Flutter + Unity)
Branch: final-integration-build
Used for: Full experience with Unity simulation
Requires:
Unity rebuild
Android tablet (real device)
APK build (NOT emulator)
🚀 Setup Instructions
🔹 1. Clone Repository
git clone <your-repo-url>
cd JourniAble
🧪 Running Development Mode (Recommended for Testing UI)
🔹 Switch to dev branch
git checkout dev
🔹 Install dependencies
flutter pub get
🔹 Run app
flutter run
✅ Supported platforms:
Chrome (Web)
Windows Desktop
Android Emulator
❌ Limitation:

Unity simulation will NOT run (by design of flutter_embed_unity)

🎮 Running Final Integration Build (FULL APP)
🔹 Switch to final build
git checkout final-integration-build
🔹 Step 1: Rebuild Unity Project (Required)

⚠️ Unity build is NOT included in this repo due to size limitations.

You must:

Open the Unity project
Export as Android Library
Replace/update:
/UnityLibrary/
🔹 Step 2: Install Flutter dependencies
flutter pub get
🔹 Step 3: Build APK
flutter build apk --debug
🔹 Step 4: Install on Android Tablet
Transfer APK to tablet OR
flutter install
📱 Device Requirements
✅ Android Tablet ONLY
❌ Not supported:
Emulator
Desktop
Web
Recommended:
Mid to high-performance tablet
Older devices may experience lag due to Unity rendering
🔥 Firebase Setup

Firebase is already configured via firebase_options.dart.

No additional setup required
No .env or API key configuration needed
Current Usage:
Authentication (basic)
User data stored in:
users/
  ├── preferences (object)
  ├── inventory (object)
  │     ├── items (list)
  │     └── coins (int)
Note:
No real-time features implemented (prototype scope)
No role-based separation (teacher/student share same structure)
⚙️ Environment Requirements

Flutter SDK:

Dart SDK: 3.9.2
Flutter revision: d693b4b9db
Android build system:
Kotlin DSL (build.gradle.kts)
Stable Gradle configs already included
⚠️ Known Limitations
Unity simulation:
Only runs on real Android devices
Not supported on emulator (Flutter Unity limitation)
Backend:
Minimal Firebase implementation
No real-time sync / analytics yet
Performance:
Depends heavily on device hardware
🛠️ Troubleshooting
❌ Unity not loading
Ensure UnityLibrary/ is properly rebuilt and included
Check Gradle sync completes without errors
❌ Build errors (Gradle)
Ensure you are using included .kts files
Do NOT modify flatDir configurations unless necessary
❌ App runs but Unity doesn’t launch
Confirm:
You are on physical Android device
Not emulator
Correct branch (final-integration-build)
