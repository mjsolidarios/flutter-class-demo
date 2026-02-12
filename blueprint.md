
# Project Blueprint

## Overview

This document outlines the plan for adding user authentication (sign-in and sign-up) to the Flutter application.

## Current Goal: Implement User Authentication

### Plan

1.  **Add Dependencies:** Add `firebase_core`, `firebase_auth`, and `go_router` to the `pubspec.yaml` file.
2.  **Configure Firebase:**
    *   Create the `.idx/mcp.json` file to enable Firebase integration.
    *   Initialize Firebase in the application.
3.  **Create Authentication Service:** Create a new file `lib/auth_service.dart` to handle Firebase Authentication logic (sign-up, sign-in, sign-out).
4.  **Create Screens:**
    *   `lib/screens/login_screen.dart`: A screen with email and password fields for users to sign in.
    *   `lib/screens/signup_screen.dart`: A screen for new users to create an account.
    *   `lib/screens/home_screen.dart`: A placeholder home screen for authenticated users.
5.  **Implement Routing:**
    *   Use `go_router` to manage navigation.
    *   Implement a redirect logic that:
        *   Shows the login/signup screens to unauthenticated users.
        *   Navigates to the home screen after a successful login/signup.
        *   Protects the home screen from unauthenticated access.
6.  **Update `main.dart`:**
    *   Initialize Firebase.
    *   Set up the `go_router` configuration.
    *   Use a `StreamBuilder` to listen to authentication state changes and redirect the user accordingly.

