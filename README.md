# BaonSense — Student Allowance Tracker

**Easy Allowance, Smart Expenses**

## About sa Project

Ang BaonSense kay application para sa mga estudyante nga gusto ma-monitor ilang baon, gasto, bayronon, ug savings. Imbis nga maglista pa sa papel or mag-compute manually, pwede na gamiton ang app para mas dali ma-track kung pila pa ang nahabilin nga kwarta.

Built ni gamit ang Flutter ug Dart. Naa na pud siyay Android support, so pwede na siya i-run directly sa Android phone.

## Main Features

- **Dashboard** — Makita ang remaining balance ug recent transactions.
- **Expenses** — Pwede mag-add, edit, delete, ug filter sa mga gasto.
- **Bills and Subscriptions** — Ma-monitor ang mga bayronon ug ma-mark kung paid na ba or wala pa.
- **Savings Goals** — Pwede mag-set ug target nga tigomon ug makita ang progress.
- **Account** — Pwede mag-register ug mag-login gamit ang email or student ID.
- **Profile** — Pwede mag-update sa name, student ID, ug monthly allowance.
- **Settings** — Notification preference, about page, ug logout.

## Technology Stack

| Technology | Gamit |
|---|---|
| Flutter | Framework sa application |
| Dart | Programming language |
| Material 3 | UI design |
| SharedPreferences | Local data storage |
| Crypto | Password hashing |
| Android SDK | Para maka-build ug run sa Android |
| GitHub | Para sa collaboration ug version control |

## 1. Mga Kinahanglan I-install

Before nimo i-run ang project, siguraduhon nga naa na ni sa imong computer:

- Git
- Flutter SDK
- Android Studio
- VS Code (optional pero mao atong gamiton)
- Flutter ug Dart extensions sa VS Code
- Android phone or Android emulator

Download links:

- Flutter: https://docs.flutter.dev/get-started/install
- Android Studio: https://developer.android.com/studio
- Git: https://git-scm.com/downloads
- VS Code: https://code.visualstudio.com/

Dili required nga sa Android Studio ka mag-code. Kinahanglan lang nato siya para sa Android SDK ug uban pang tools nga gamiton sa pag-build sa Android application.

Pwede ra gihapon mag-code gamit ang VS Code.

## 2. Pag-setup sa Flutter ug Android SDK

Kung first time pa nimo mag-Flutter development, i-install ang Flutter SDK ug i-add ang `flutter/bin` folder sa Environment Variables (PATH) sa Windows.

Human ana, open CMD ug i-run:

```
flutter --version
```

Kung mugawas ang Flutter version, okay na ang Flutter installation.

Sunod, open Android Studio ug adto sa **SDK Manager**.

Siguraduhon nga naa ang mga necessary tools:

- Android SDK Platform
- Android SDK Build-Tools
- Android SDK Platform-Tools
- Android SDK Command-line Tools
- Android Emulator (kung emulator imong gamiton)
- NDK ug CMake, kung required sa build

Human ma-install, balik sa CMD:

```
flutter doctor
```

Kini nga command mag-check kung kumpleto ba ang development environment or naa pay kulang.

Kung naay problema sa Android licenses, i-run:

```
flutter doctor --android-licenses
```

Basaha ug i-accept ang required licenses.

Human ana, i-check balik:

```
flutter doctor
```

Ang importante kay okay ang Flutter ug Android toolchain. Kung naay warning para sa Windows desktop development or laing platform nga dili nato gamiton, dili necessarily problema para sa Android.

Official Android setup guide:

https://docs.flutter.dev/platform-integration/android/setup

## 3. Pag-clone sa Repository

Open CMD, then adto sa folder kung asa nimo gusto ibutang ang project.

Example:

```
cd %USERPROFILE%\Documents
```

Dayon i-clone ang repository:

```
git clone https://github.com/darwinkarlmorano-jpg/student-allowance-flutter.git
```

Sulod sa project folder:

```
cd student-allowance-flutter
```

Open ang project sa VS Code:

```
code .
```

Kung naka-clone na ka daan, dili na kinahanglan mag-clone balik.

Kung naa kay existing changes, i-check usa gamit ang `git status` before mag-pull.

Para makuha ang Android version samtang wala pa na-merge sa main:

```
git fetch origin
git switch frontend-improvements
git pull
```

Kung wala pa kay local branch nga `frontend-improvements`, normally himuon ra na sa Git gikan sa remote branch.

Kung na-merge na ang Android support sa main branch:

```
git switch main
git pull origin main
```

## 4. Pag-install sa Dependencies

Sulod sa project folder, i-run:

```
flutter pub get
```

Kini ang mag-download sa mga packages nga ginagamit sa application.

Murag `npm install` ra pud ni kung familiar ka sa web development.

Dili na kinahanglan mag-download manually sa SharedPreferences ug Crypto packages kay Flutter na ang bahala ana.

**Important:** Kinahanglan naa ka sa project folder kung asa makita ang `pubspec.yaml`.

## 5. Pag-connect sa Android Phone

Kung actual Android phone imong gamiton imbis emulator:

1. Open Settings sa imong phone.
2. Adto sa About Phone.
3. Pangitaa ang Build Number. Sa Samsung, naa ni kasagaran sa Software Information.
4. I-tap ang Build Number seven times para ma-enable ang Developer Options.
5. Balik sa Settings ug open Developer Options.
6. I-enable ang USB Debugging.
7. I-connect ang phone sa computer gamit ang USB cable.
8. Kung naay prompt nga Allow USB Debugging, i-allow para sa imong trusted computer.

Human ana, open CMD ug i-run:

```
flutter devices
```

Example output:

```
Found connected devices:

Android Phone • DEVICE_ID • android-arm64
Chrome        • chrome    • web-javascript
Windows       • windows   • windows-x64
```

Kung makita imong phone sa listahan, pwede na nato i-run ang application.

Kung wala makita, i-check ang USB cable, USB debugging, ug USB driver sa phone. Siguraduhon pud nga data cable ang gigamit, dili charging-only cable.

## 6. Pag-run sa Application sa Android

Kung connected na imong phone, i-run:

```
flutter run -d DEVICE_ID
```

Ilisi ang `DEVICE_ID` sa actual device ID nga makita sa `flutter devices`.

Pwede ra pud:

```
flutter run
```

Kung daghan available devices, pili-a ang Android device kung pangutan-on ka.

Medyo dugay ang first build kay mag-prepare pa ang Gradle ug mag-download sa necessary files.

Kung successful ang build, automatic nga ma-install ug ma-open ang application sa imong phone.

Dili na kinahanglan mag-install manually sa APK kung `flutter run` imong gigamit.

## 7. Kung Android Emulator Imong Gamiton

Kung wala kay Android phone, pwede ra mag-emulator.

1. Open Android Studio.
2. Adto sa Device Manager.
3. Create ug virtual device.
4. Pili ug phone model.
5. Download ug compatible Android system image.
6. I-start ang emulator.

Human ma-open ang emulator:

```
flutter devices
```

Dayon:

```
flutter run -d EMULATOR_ID
```

Ilisi ang `EMULATOR_ID` sa actual ID sa emulator.

Kung medyo hinay imong laptop, mas convenient usahay nga actual Android phone na lang imong gamiton.

## 8. Pag-modify sa Frontend

Kung gusto ka mag-usab sa UI, naa kasagaran ang frontend files sulod sa `lib/`.

| File | Gamit |
|---|---|
| `lib/main.dart` | Main entry point sa app |
| `lib/app_theme.dart` | Colors, theme, ug overall design |
| `lib/screens/login_screen.dart` | Login page |
| `lib/screens/register_screen.dart` | Registration page |
| `lib/screens/main_shell.dart` | Main navigation |
| `lib/screens/feature_pages.dart` | Dashboard, expenses, bills, savings, profile, ug settings |
| `lib/widgets/app_widgets.dart` | Reusable UI components |

Pwede ra nimo i-edit ang files sa VS Code samtang nagdagan ang application sa imong phone.

After mag-save sa changes, balik sa terminal kung asa nag-run ang Flutter.

| Key | Gamit |
|---|---|
| `r` | Hot reload |
| `R` | Hot restart |
| `q` | Stop ang application |
| `d` | Disconnect sa debugger pero padayon ang app |
| `h` | Tan-awon ang available commands |

Ang hot reload kay useful kung colors, buttons, text, layouts, ug uban pang UI elements lang imong giusab.

Dili na kinahanglan mag-build ug APK balik kada naay gamay nga changes.

## 9. Pag-build ug APK

Kung gusto nimo maghimo ug APK nga pwede i-install sa Android phone without connecting sa computer, i-run:

```
flutter build apk --debug
```

Makita ang APK diri:

```
build/app/outputs/flutter-apk/app-debug.apk
```

Pwede nimo i-transfer ang APK sa laing Android phone para ma-test nila.

Para sa release-mode build:

```
flutter build apk --release
```

Makita siya diri:

```
build/app/outputs/flutter-apk/app-release.apk
```

**Note:** Ang current Android setup kay default development signing pa. Kinahanglan pa ug proper application ID ug release signing configuration before i-publish sa Google Play Store.

## 10. Pag-test sa Application

Para ma-check kung functional ang application:

1. Open ang application.
2. Pindota ang Create an Account.
3. Fill out ang name, student ID, email, ug password.
4. Ang password kinahanglan at least six characters.
5. Human mag-register, sulayi ug logout.
6. Login balik gamit ang email or student ID.
7. Sulayi ug add, edit, ug delete sa expenses.
8. Sulayi ang bills ug subscriptions.
9. Create ug savings goal ug add ug savings.
10. Check kung sakto ang remaining balance.
11. Close ang application ug open balik para ma-check kung naa pa ang saved data.

Kung naay bug, mas maayo i-record kung unsa imong gibuhat before nahitabo ang error para dali ra ma-reproduce.

## 11. Backend ug Database

Sa current version sa application, local storage ra ang gigamit.

Meaning, ang account ug allowance records kay naka-save mismo sa device gamit ang SharedPreferences.

Dili kinahanglan mag-setup ug:

- Separate backend server
- PostgreSQL or MySQL
- Firebase
- Python virtual environment
- API keys
- `.env` file
- ADB reverse connection

Pwede magamit ang main features without internet once installed na ang application.

Pero tungod kay local storage ra ang gigamit:

- Dili automatic ma-sync ang data sa lain nga device.
- Ang current demo kay para sa usa ka local account.
- Wala pay online account recovery.
- Wala pay actual push notification service.
- Posibleng mawala ang data kung i-clear ang app storage or i-uninstall ang application.

Naa siyay password hashing, pero dili pa ni production-grade authentication. Ayaw gamita imong personal or important nga password sa pag-test.

## 12. Project Structure

```
student-allowance-flutter/
|
|-- android/
|   |-- app/
|   |-- gradle/
|   |-- build.gradle.kts
|   |-- settings.gradle.kts
|   `-- gradle.properties
|
|-- lib/
|   |-- main.dart
|   |-- app_theme.dart
|   |
|   |-- models/
|   |   |-- allowance_record.dart
|   |   `-- savings_goal.dart
|   |
|   |-- services/
|   |   |-- app_data.dart
|   |   `-- auth_service.dart
|   |
|   |-- screens/
|   |   |-- login_screen.dart
|   |   |-- register_screen.dart
|   |   |-- main_shell.dart
|   |   `-- feature_pages.dart
|   |
|   `-- widgets/
|       `-- app_widgets.dart
|
|-- .gitignore
|-- .metadata
|-- pubspec.yaml
|-- pubspec.lock
`-- README.md
```

- `android/` — Android-specific configuration ug build files.
- `lib/` — Main source code sa application.
- `models/` — Structure sa records ug savings data.
- `services/` — Authentication, application logic, ug local storage.
- `screens/` — Mga pages sa application.
- `widgets/` — Mga reusable UI components.
- `pubspec.yaml` — Project configuration ug dependencies.
- `pubspec.lock` — Exact package versions nga gigamit.
- `README.md` — Instructions para sa developers.

## 13. GitHub Collaboration

Para dili mag-conflict ang atong mga changes, mas maayo nga naay separate branch ang matag developer.

Before mag-modify, i-check unsa imong current branch:

```
git branch
```

Ang naay asterisk mao imong active branch.

Kung mag-create ug bagong development branch:

```
git switch -c branch-name
```

Example:

```
git switch -c improve-dashboard
```

After mag-modify sa files, i-check ang changes:

```
git status
git diff
```

Kung okay na, i-stage ang mga files nga imong giusab.

Example:

```
git add lib/
```

Dayon mag-commit:

```
git commit -m "Improve dashboard design"
```

Para ma-upload sa GitHub ang bag-ong branch:

```
git push -u origin improve-dashboard
```

Sa sunod nga push sa same branch:

```
git push
```

Human ma-push, pwede na mag-create ug Pull Request sa GitHub para ma-review ang changes before i-merge sa main branch.

Ayaw diretso ug push sa main kung wala pa na-test ang changes or wala pa nasabotan sa team.

Ayaw pud i-upload ang generated build files, personal configuration, ug secret credentials.

## 14. Common Problems ug Solutions

### Flutter command not recognized

I-check kung naka-add ba ang Flutter SDK `bin` folder sa Windows PATH.

### Android phone not detected

I-check ang USB debugging, cable, USB driver, ug authorization prompt.

I-run balik:

```
flutter devices
```

### Android license error

```
flutter doctor --android-licenses
```

### Daghan errors sa Dart files

Sulayi usa ug install sa dependencies:

```
flutter pub get
```

### Gradle or build error

Basaha usa ang actual error sa terminal. Kung related sa generated build files or cache, pwede sulayan:

```
flutter clean
flutter pub get
flutter run
```

### Walay android folder

Siguraduhon nga naa ka sa branch nga naay Android support.

Kung naa kay old version sa project nga wala pa jud Android platform files, pwede mag-generate gamit ang:

```
flutter create --platforms=android .
```

Pero kung naa na ang `android/` folder sa repository, dili na kinahanglan buhaton ni.

### GitHub permission denied (403)

Siguraduhon nga gi-add ka as collaborator ug na-accept nimo ang invitation.

### GitHub email privacy error (GH007)

Adto sa:

https://github.com/settings/emails

Kuhaa ang GitHub-provided noreply email ug gamita sa local Git configuration:

```
git config --local user.email "YOUR_NOREPLY_EMAIL"
```

Kung ang latest local commit wala pa na-push ug mao ang hinungdan sa error:

```
git commit --amend --reset-author --no-edit
```

Dayon sulayi ug push balik.

## 15. Current Development Status

- [x] Flutter application source code
- [x] Local storage implementation
- [x] Android platform support
- [x] Android APK compilation
- [x] Installation ug launch sa physical Android device
- [ ] Complete functionality testing
- [ ] Frontend improvements
- [ ] Custom Android application icon
- [ ] Final Android release configuration

Successfully na-build ug na-run ang Android application sa Samsung Galaxy A54 nga naggamit ug Android 14.

Under development pa ang application, so possible pa nga naay changes sa design, features, ug implementation.

## Useful Commands

| Command | Gamit |
|---|---|
| `flutter doctor` | Check development environment |
| `flutter devices` | Check connected devices |
| `flutter pub get` | Install dependencies |
| `flutter run` | Run application |
| `flutter clean` | Clear generated build files |
| `flutter analyze` | Check code issues |
| `flutter build apk --debug` | Generate debug APK |
| `flutter build apk --release` | Generate release-mode APK |
| `git status` | Check local changes |
| `git branch` | Check active branch |
| `git pull` | Kuhaon ug i-integrate ang remote updates |
| `git push` | Upload local commits |

---

**BaonSense — Easy Allowance, Smart Expenses**