# marksnewapp

A Flutter web app for managing student marks using Firebase Firestore.

## Getting Started

This project is a Flutter application that allows entering and viewing student marks stored in Firebase.

### Prerequisites

- Flutter SDK
- Firebase project with Firestore enabled

### Setup

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure Firebase in your project (the config is already in `lib/main.dart`)

### Running Locally

```bash
flutter run -d web
```

### Deployment to GitHub Pages

This project is configured for automatic deployment to GitHub Pages.

1. Push your code to the `main` branch
2. Go to your repository settings > Pages
3. Set source to "GitHub Actions"
4. The workflow will automatically build and deploy on each push

### Firebase Configuration

The Firebase config is hardcoded in `lib/main.dart`. For production, consider using environment variables.

Make sure to add your GitHub Pages domain to the authorized domains in Firebase Console:

- Go to Firebase Console > Authentication > Settings > Authorized domains
- Add `cuddlymao.github.io` (replace with your GitHub username)

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
