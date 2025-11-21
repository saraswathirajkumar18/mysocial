# MySocial App – Documentation

## Architecture

 MVVM (Model-View-ViewModel) architecture
 State Management: Provider

## Packages Used

 cupertino_icons– for iOS style icons
 google_fonts – for custom fonts
 http– for API calls
 provider– for state management
 shared_preferences – for local caching
 connectivity_plus– to check internet connectivity
 firebase_core – Firebase initialization
 firebase_messaging– push notifications

## Screens & Features

 Login Page – Allows user login with mobile number and OTP validation
 Home Screen – show posts,profile and settings menu option
 Post Screen – Displays post details from API; offline cache support
 Profile Screen – Displays user information
 Settings Screen – Displays app info and logout option

## API Flow

1. Post API – Fetches posts from backend
2. Offline Handling:
    If offline and cached data exists → load cached posts
    If no cached data → show "No posts available"
3. Error Handling:
    If API fails or list is empty → show retry button
4. ViewModels:
    LoginViewModel – validates mobile number, sends OTP (`sendOtp()`), verifies OTP (`login()`), resets login on logout (`resetLoggingIn()`)
    PostViewModel – checks internet connectivity, fetches posts from api(`fetchPost()`), updates `postList`, caches posts locally-savePostsToCache(),feych data from shared preference-loadCachedPosts().

## Models
 Login & Post Models
 `fromJson()` – converts JSON response into Post object
 `toJson()` – converts Post object into Map<String, String> for local storage with SharedPreferences

## State Management

 Provider handles state updates for login, posts, and connectivity
 ViewModels notify UI about data changes, which automatically updates the views

## Getting Started
1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Connect device/emulator
4. Run `flutter run` or `flutter run --release`

## Screenshots

- Splash Screen
![splashscreen](screenshots/splash_screen.jpeg)
- Login Page
![login](screenshots/login_page_otp.jpeg) 
![login](screenshots/login_page.jpeg)
- Home Screen 
![home](screenshots/home_screen.jpeg)
- Post Screen
![postscreen](screenshots/post_screen.jpeg)
![postscreen](screenshots/offline_post_screen.jpeg)
![postscreen](screenshots/scroll_post_page.jpeg)
- Profile Screen
![profilescreen](screenshots/profile.jpeg)
- Settings Screen
![settingsscreen](screenshots/settings.jpeg)

