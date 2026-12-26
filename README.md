# FlowChat

<p align="center">   <strong>A Modern Communication & Collaboration Experience</strong> </p>

<p align="center">   A feature-rich mobile application built with Flutter, bringing messaging, collaboration, file management, online meetings, and media editing together in one unified experience. </p>

<p align="center">   <img src="https://img.shields.io/badge/Flutter-Framework-02569B?logo=flutter&logoColor=white" />   <img src="https://img.shields.io/badge/Dart-Language-0175C2?logo=dart&logoColor=white" />   <img src="https://img.shields.io/badge/Firebase-Backend-FFCA28?logo=firebase&logoColor=black" />   <img src="https://img.shields.io/badge/Riverpod-State%20Management-5C6BC0" />   <img src="https://img.shields.io/badge/Platform-iOS%20%7C%20Android-333333" /> </p>

---

## Overview

**FlowChat** is a modern communication and productivity application developed using Flutter for Android and iOS.

The application brings together real-time messaging, group conversations, audio and video communication, collaborative meetings, file management, and advanced media editing capabilities into a unified mobile experience.

Built with a modular architecture and scalable development practices, FlowChat focuses on delivering a smooth, consistent, and intuitive user experience.


## Screenshots

### App Overview

<table>
<tr>
<td align="center"><b>Login</b></td>
<td align="center"><b>Registration</b></td>
<td align="center"><b>Email Verification</b></td>
<td align="center"><b>Profile Details</b></td>
</tr>
<tr>
<td><img src="screenshots/app_overview/login.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/registration.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/email_verification.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/profile_details.jpg" width="100%" height="260" style="object-fit:contain;"></td>
</tr>
<tr>
<td align="center"><b>Language Selection</b></td>
<td align="center"><b>Storage Settings</b></td>
<td align="center"><b>File Storage</b></td>
<td align="center"><b>Image Storage</b></td>
</tr>
<tr>
<td><img src="screenshots/app_overview/language_selection.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/storage_settings.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/file_storage.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/image_storage.jpg" width="100%" height="260" style="object-fit:contain;"></td>
</tr>
</table>

### Image Editing & Conversion

<table>
<tr>
<td align="center"><b>Image Editing Tools</b></td>
<td align="center"><b>Image Filters</b></td>
<td align="center"><b>Image Converter</b></td>
<td align="center"><b>Image to Text</b></td>
</tr>
<tr>
<td><img src="screenshots/app_overview/img_editing_tools.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/img_52.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/img_converter.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/img_to_txt_converter.jpg" width="100%" height="260" style="object-fit:contain;"></td>
</tr>
</table>

### Audio Editing & Conversion

<table>
<tr>
<td align="center"><b>Audio Storage</b></td>
<td align="center"><b>Audio Editor</b></td>
<td align="center"><b>Audio Converter</b></td>
<td align="center"><b>Audio Merging</b></td>
</tr>
<tr>
<td><img src="screenshots/app_overview/audio_storage.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/audio_editor.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/audio_converter.jpg" width="100%" height="260" style="object-fit:contain;"></td>
<td><img src="screenshots/app_overview/audio_merging.jpg" width="100%" height="260" style="object-fit:contain;"></td>
</tr>
</table>

---

## Key Features

### Communication

## Key Features

### Communication

- One-to-one messaging.
- Group conversations and messaging.
- Image, video, audio, and document sharing.
- Image & audio editing.
- Image, video, audio, and document format converters.
- Image, video, audio, and document size compressor.
- Real-time communication features.
- Audio and video calling.
- Collaborative online meetings.
- Screen-sharing capabilities.

### File Management

- Centralized file management experience.
- Organize images, videos, documents, audio, and messages.
- Access and manage shared media.
- Integrated file browsing experience.

### Media Editing

- Image editing with filters, cropping, drawing, and stickers.
- Audio recording and editing.
- Audio trimming, merging, and fade effects.
- Audio conversion and compression.
- Image conversion and processing.

### Productivity

- OCR-based text recognition.
- Multi-language interface.
- Customizable application experience.
- Organized navigation and feature-based modules.

---

## Technology Stack

| Technology         | Purpose                               |
| ------------------ | ------------------------------------- |
| Flutter            | Cross-platform mobile development     |
| Dart               | Application programming language      |
| Firebase           | Backend services and media management |
| Cloud Firestore    | Cloud database                        |
| Agora              | Audio/video communication             |
| Riverpod           | State management                      |
| GoRouter           | Navigation and routing                |
| Clean Architecture | Maintainable application structure    |
| MVVM               | Presentation architecture             |

## Architecture

FlowChat follows a feature-first hybrid architecture combined with Clean Architecture and MVVM principles.

The project structure separates application features, business logic, data handling, and presentation components to improve maintainability and scalability.

**Key architectural principles:**

- Feature-based modular organization.
- Separation of concerns.
- Reusable UI components.
- Centralized state management using Riverpod.
- Structured navigation and routing.
- Maintainable data and service layers.

## Supported Platforms

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/Android-Supported-3DDC84?logo=android&logoColor=white](https://img.shields.io/badge/Android-Supported-3DDC84?logo=android\&logoColor=white)" />
&#x20; \<img src="[https://img.shields.io/badge/iOS-Supported-000000?logo=apple&logoColor=white](https://img.shields.io/badge/iOS-Supported-000000?logo=apple\&logoColor=white)" />
\</p>

FlowChat is designed specifically for mobile platforms, supporting both Android and iOS.

---

## Project Structure

```text
FlowChat/
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   ├── theme/
│   │   ├── router/
│   │   ├── services/
│   │   └── utils/
│   │
│   ├── features/
│   │   ├── authentication/
│   │   ├── onboarding/
│   │   ├── messaging/
│   │   ├── groups/
│   │   ├── calls/
│   │   ├── meetings/
│   │   ├── storage/
│   │   ├── media_viewers_and_editor/
│   │   └── settings/
│   │
│   └── main.dart
│
├── screenshots/
│   └── onboarding/
│       ├── language_selection.jpg
│       ├── onboarding_Privacy.jpg
│       ├── onboarding_complete.jpg
│       ├── onboarding_features.jpg
│       └── onboarding_welcome.jpg
│
├── pubspec.yaml
└── README.md
```


## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Firebase project configuration
- Required platform development tools

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/ClincePaul/FlowChat.git
```

**2. Navigate to the project directory**

```bash
cd FlowChat
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

**Note:** Configure the required Firebase and third-party service credentials before running the application.

---

## Developer

\<p align="center">
&#x20; \<strong>Clince Paul\</strong>
&#x20; \<br/>
&#x20; Flutter Developer | Mobile Application Developer
&#x20; \<br/>\<br/>
&#x20; \<a href="[https://github.com/ClincePaul](https://github.com/ClincePaul)">GitHub\</a>
&#x20; \&nbsp; • \&nbsp;
&#x20; \<a href="[https://www.linkedin.com/in/clince-paul-724431239/](https://www.linkedin.com/in/clince-paul-724431239/)">LinkedIn\</a>
\</p>

---

\<p align="center">
&#x20; \<strong>FlowChat\</strong>
&#x20; \<br/>
&#x20; Bringing communication and productivity together.
&#x20; \<br/>\<br/>
&#x20; Made with Flutter ❤️
\</p>
