My Grocery Shop App

A simple Flutter application that simulates an online grocery shopping experience.
Users can log in, browse products, read news, view information about the company, and manage their basket.
This project is beginner-friendly and uses Flutter + Provider for state management.

Features

Login System – Simple email & password validation (local, no database yet).
Shop Page – Displays a list of products that users can add to the basket.
Basket Page – Shows all added products with total price and a remove option.
Newsstand Page – Displays different news categories.
Info Page – Shows company-related info with a cool grid design.
Profile Page – Displays user profile and includes a button to log in.
Navigation Drawer – Easy app navigation using sidebar menu.
Provider State Management – Handles basket data dynamically.

Technologies Used

Flutter (UI Framework)

Dart (Programming Language)

Provider Package (for state management)

Material Design (for app design and layout)

How It Works

1. Launch the App

When you open the app, it starts at the Shop page by default.

2. Navigation Drawer

Open the drawer to navigate between:

Shop

Newsstand

Who We Are (Info)

My Profile

Basket

3. Login

Go to the Profile page and tap “Sign In” to open the Login screen.
Use these credentials:

Email: admin@example.com
Password: 12345

If correct You’ll see a Login Successful message.

4. Shopping

Tap the Add to Cart icon on a product to add it to the basket.

You’ll see a red notification badge showing the number of items.

5. Basket Page

Shows all the items you added, their price, and the total cost.
You can also delete items from your basket.

Beginner Concepts You’ll Learn

Flutter widget structure Scaffold, AppBar, ListView

Navigation using Navigator.pushNamed()

Managing app-wide data using Provider

Form validation (Form, TextFormField, and GlobalKey<FormState>)

Basic UI styling using Container, BoxDecoration, Icons, and Colors

State management (ChangeNotifier and notifyListeners())

Installation Guide

Make sure you have Flutter SDK installed.
Check by running:

flutter --version

Clone or download this project.

Open it in VS Code or Android Studio.

Install dependencies:

flutter pub get

Run the app:

flutter run

Developer Info

Developer: Arnhel Jay Grisola
Language: Dart
Framework: Flutter
App Name: My Grocery Shop App

Notes

The login system is local no database or API yet.

You can easily expand this project to include:

Firebase authentication

Real product data

Checkout system

User profile editing
