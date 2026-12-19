# AeroDiary

**Group:** ALPHA
**Members:** Sumama Qazi (B24S0072CS012), Muzammil Khan (B24S0876CS041), Abdullah Azam (B24S0809CS033), Pir Ayan Ali Shah (B23F0508CS076)

## Description
AeroDiary is an offline travel diary for flyers. Log a flight, rate the flight, the airport and the food, add a photo, and get next trip ideas from your own ratings. Everything is saved on the phone in a local SQLite database, so it works without internet and keeps your data after the app is closed.

## Features (Assignment 3)
- Add, view, edit and delete journeys (delete asks for confirmation)
- Pick airports from a built in list of 54 airports; distance and flight time are filled in automatically
- Ratings for seat, crew, comfort, cleanliness, queues, wifi and food, plus the meal you tried
- Photo from the camera or gallery for each journey (camera permission denial is handled)
- Search by airport or airline, filter by rating and year, sort by date, rating or distance
- Form validation with clear error messages
- Airport Reviews, Stats and Badges worked out from your own journeys
- Next trip suggestions and a wishlist saved in the database
- Settings saved in the database: home airport, km or miles, flight speed, show price

## Database
SQLite through the `sqflite` package. Tables: `journeys`, `wishlist`, `settings`.
The database code lives in `lib/data/` and screens only talk to it through `lib/state/app_state.dart`.

## Tech stack
Flutter, Dart, SQLite (sqflite), image_picker

## Setup
1. Install Flutter and Android Studio (with the Android SDK)
2. `git clone https://github.com/sumamaqazi098/aerodiary.git`
3. `cd aerodiary`
4. `flutter pub get`
5. Connect an Android phone with USB debugging on
6. `flutter run`

## Screens
1. Home (journey list, search)  2. Add/Edit Journey  3. Journey Detail
4. Airport Reviews  5. Next Trip Suggestions (+ Wishlist)  6. Stats & Badges
7. Filter sheet  8. Settings
