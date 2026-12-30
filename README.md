# Recipes - Lab 3 (Mobile Information Systems)

**Index:** 236010

A Flutter app for browsing recipes from [TheMealDB API](https://www.themealdb.com/api.php).

## Features

- Categories and meals with search
- Recipe details with ingredients, instructions and a YouTube link
- Favorite recipes, saved on the device
- Random recipe of the day
- Daily local notification at 10:00 and push notifications with Firebase Cloud Messaging

## Project structure

- `lib/models` - data classes
- `lib/services` - API, favorites and notifications
- `lib/screens` - screens
- `lib/widgets` - reusable widgets

## Running

```bash
flutter pub get
flutter run
```

## Screenshots

| Meals | Favorites | Random recipe | Notification |
|---|---|---|---|
| <img src="screenshots/01_meals.png" width="200"> | <img src="screenshots/02_favorites.png" width="200"> | <img src="screenshots/03_random_recipe.png" width="200"> | <img src="screenshots/04_notification.png" width="200"> |
