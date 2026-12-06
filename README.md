# User Feedback App

A Flutter application for collecting user feedback, attaching
images/videos, storing feedback locally, and exporting records as a CSV
file.

## Features

-   Google Sign-In with Firebase Authentication
-   User details form with name, Gmail address, and 10-digit contact
    validation
-   Bug/feedback details form
-   Image and video selection
-   Save media files to device storage
-   Store user, feedback, and media information in SQLite
-   Biometric authentication before CSV export
-   Export feedback data as a CSV file
-   BLoC state management

## Application Flow

1.  Sign in with Google.
2.  Enter user details.
3.  Enter bug/feedback details.
4.  Select optional images and/or a video.
5.  Save the feedback and media.
6.  View the Thank You screen.
7.  Export feedback as CSV when needed, or submit another feedback
    entry.

## Tech Stack

-   Flutter and Dart
-   `flutter_bloc` for state management
-   Firebase Authentication for Google sign-in
-   SQLite (`sqflite`) for local storage
-   `image_picker` for selecting images and videos
-   `FileSaverPlus` for saving files
-   Biometric authentication for protecting CSV export

Check `pubspec.yaml` for the exact package names and versions used by
this project.

## Project Structure

The project uses a feature-based structure. Main areas include:


lib/
├── main.dart
└── features/
    ├── auth/
    │   ├── 
    │   │     screens/
    │   │       └── login_screen.dart
    │   └── servise/
    │       └── authwrapper.dart
    └── feedback/
        ├── bloc/
        │   ├── bug/
        │   ├── export/
        │   ├── login/
        │   ├── medial/
        │   └── userdetail/
        ├── screen/
        │   ├── userdetailscreen.dart
        │   ├── bugscreen.dart
        │   ├── medialcollectionscreen.dart
        │   └── thanksscreen.dart
        └── servise/
            ├── databaseservise.dart
            ├── biometricservise.dart
            ├── csvexportservice.dart
            └── googlelogin.dart
```

Some folder names intentionally retain the spelling used in the project,
such as `servise` and `medial`.

## Local Database

The app stores information in SQLite.

### `user_details`

Stores user information and feedback fields:

-   `id`
-   `name`
-   `email`
-   `contact`
-   `issue_title`
-   `category`
-   `description`

### `media_files`

Stores information about media associated with a user:

-   `id`
-   `user_id`
-   `file_uri`
-   `file_name`
-   `media_type`
-   `created_at`

The `user_id` field associates a media record with its user record.

## Setup

### Requirements

-   Flutter SDK and Dart SDK
-   Android Studio or another Flutter-compatible IDE
-   Android device or emulator
-   Firebase project configured for Android
-   Firebase `google-services.json` file

### Run the project

1.  Clone or download this repository.

2.  Open the project folder in a terminal.

3.  Install dependencies:

    flutter pub get


4.  Configure Firebase:

    -   Create or select a Firebase project.
    -   Register the Android app using the package name from this
        project.
    -   Place `google-services.json` in `android/app/`.
    -   Configure Google Sign-In and add SHA fingerprints in Firebase
        where required.

5.  Run the app:
    flutter run


## Testing a Fresh Installation

To test with a fresh local database:

1.  Uninstall the app from the Android device.
2.  Install and run it again using `flutter run`.

Android normally removes app-private files, including its private SQLite
database, when the app is uninstalled. Android backup/restore may
restore some app data. Files saved in shared storage, such as the
Downloads folder, may remain and need to be deleted separately.

## CSV Export

The Export Feedback CSV action is available on the Thank You screen.

When export is started:

1.  The export BLoC emits a loading state.
2.  The app requests biometric authentication.
3.  If authentication succeeds, the CSV export service creates the CSV
    file.
4.  The UI displays the success or error result.

The CSV is generated when the export action is used; entering user
details does not automatically create a CSV file.

## Important Notes

-   Do not commit secrets or private credentials to source control.
-   Confirm Android storage permissions and file-saving behavior for the
    Android versions you support.
-   Test Google Sign-In, biometric authentication, media saving, and CSV
    export on a physical device.

## Useful Flutter Commands

flutter pub get
flutter analyze
flutter run
flutter clean
