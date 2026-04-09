# StayConnect App Documentation

## 📱 Pages Overview

### `main.dart`
This file acts as the entry point of the Flutter application. 
- It ensures bindings are initialized and connects to Firebase securely via `Firebase.initializeApp()`.
- It sets up the `MaterialApp` widget, supplying the central `AppTheme` and defining the core routing configuration (`/`, `/login`, `/signup`, `/listings`, `/profile`).

### Home Screen (`home_screen.dart`)
The root landing page (`/`) that introduces users to the application.
- **Hero Banner:** A large, immersive "Global stays with local soul" display featuring a gradient overlay on top of an image.
- **Authentication State Awareness:** The app bar uses a `StreamBuilder` listening to `FirebaseAuth.instance.authStateChanges()`. If the user is unauthenticated, the app displays Login/Sign Up buttons. If authenticated, it displays the user's name (linking to the Profile) and a Logout button.
- **Destinations List:** A horizontally scrolling list built with `ListView.builder` displaying popular destination cards. Clicking a card directs the user to the `/listings` page.

### Login Screen (`login_screen.dart`)
The sign-in screen (`/login`) for returning users.
- Built with standard `TextFormField` components for Email and Password inputs.
- Uses `FirebaseAuth.instance.signInWithEmailAndPassword` to handle authentication.
- Includes a smooth loading state (`CircularProgressIndicator`) and provides `SnackBar` feedback if authentication fails (e.g., incorrect password). 
- Upon success, redirects the user efficiently using `Navigator.pushReplacementNamed`.

### Sign Up Screen (`signup_screen.dart`)
The registration screen (`/signup`) for new users.
- Collects the user's `Full Name`, `Email`, and `Password`.
- Securely creates an account using `FirebaseAuth` and importantly calls `updateDisplayName` so the user's full name is available immediately inside the app.
- Like the login page, it handles loading states, error dialogues via SnackBars, and automatically logs the user in upon successful registration.

### Listings Screen (`listing_screen.dart`)
The browsing catalog (`/listings`) where all homestays and packages are presented.
- **Main View:** A vertical list of premium property cards created using `ListView.builder` and `Card` widgets. Shows imagery, pricing, and key amenities.
- **Listing Details Modal:** Tapping on any card triggers `showModalBottomSheet`. This slides up a detailed, scrollable overlay covering 85% of the screen. Inside, users can see high-definition images, a full description text block, a placeholder "Location Map," and a "Reserve Now" button without losing the context of the main list behind it.

### Profile Screen (`profile_screen.dart`)
The user dashboard and settings page (`/profile`).
- Dynamically retrieves the current user session context via `FirebaseAuth.instance.currentUser` to display their exact email and profile name.
- Highlights a circular avatar utilizing the first letter of their name.
- Includes a mock configuration menu constructed via `ListTile` widgets for elements like "Personal Information" and "Booking History".
- Implements a functional, styled `OutlinedButton` at the bottom dedicated solely to terminating the user session and resetting the app navigation stack.

### Pill Search Bar (`pill_search_bar.dart`)
*(Component)* Although not a standalone page, this is a distinct custom widget.
- It is a stylized, rounded container mimicking popular search filters (Where, When, Who).
- Uses `Expanded` and `InkWell` to make individual segments of the bar interactive.
- Upon clicking the search icon, it triggers a temporary SnackBar message before forcefully navigating to the `/listings` screen.

---

## 🛠️ Complete List of Flutter Widgets Used

The `StayConnect` modern user interface heavily relies on the composition of these standard Material and Flutter core widgets:

### Structural & Layout
- `MaterialApp`
- `Scaffold`
- `AppBar`
- `Container`
- `SizedBox`
- `Padding`
- `Center`
- `Column`
- `Row`
- `Expanded`
- `Stack`
- `Positioned`
- `SingleChildScrollView`
- `ListView.builder`

### Visuals & Styling
- `Text`
- `Icon`
- `Image` (specifically `Image.network` for remote URLs)
- `ClipRRect`
- `Card`
- `CircleAvatar`
- `BoxDecoration`
- `LinearGradient`
- `Theme` & `ThemeData`

### Interactive Elements
- `ElevatedButton`
- `OutlinedButton`
- `TextButton`
- `IconButton`
- `GestureDetector`
- `InkWell`
- `ListTile`

### Forms & Input
- `TextFormField`
- `InputDecoration`

### Feedback & Overlays
- `StreamBuilder` (Listens to Auth state)
- `CircularProgressIndicator` (Loading states)
- `SnackBar` (Floating system alerts)
- `ScaffoldMessenger`
- `showModalBottomSheet` (Detailed listing view overlay)
