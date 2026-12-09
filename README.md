# QuickRecipes

QuickRecipes helps students, home cooks, and food enthusiasts discover recipes and save favorites. Previously loaded recipes remain available when the internet connection is unavailable.

## API used

[DummyJSON Recipes API](https://dummyjson.com/recipes)

## Features

- Browse recipes from cuisines around the world
- View recipe details, including cuisine, rating, total preparation and cooking time, ingredients, and instructions. 
- Save favorite recipes (with Hive)
- Access previously cached recipes offline, with an "Offline" banner
- Refresh recipes with pull-to-refresh and view loading and error states

## Members and Contributions
| Member                   | Contribution                                                                  |
|--------------------------|-------------------------------------------------------------------------------|
| Ron Miguel R. Garcia        | Recipe Detail screen, Hive caching, offline banner                         |
| Eureka Yoj Bernabe       | Favorites and Loading Screen                                                  |
| Tristan Paolo C. De Castro  | Homepage Screen, Navigation, Recipe Provider setup, API service, APK build |

## How to run

Install Flutter, then run these commands from the project directory:

```bash
flutter pub get
flutter run
```

## Screenshots

### Home screen

![QuickRecipes Home screen](screenshots/home.png)

### Recipe Details screen

![Recipe Details screen](screenshots/recipe-details.png)

### Favorites screen

![Favorites screen](screenshots/favorites.png)

### Offline mode

Offline mode is shown on the Home screen when cached recipes are available.

![Home screen showing cached recipes offline](screenshots/offline-mode.png)

### Loading Screen
![Loading Screen](screenshots/loading-screen.jpg)

### Error State

Error state is shown when the app is offline and has no recipes saved in cache

![Error State](screenshots/error-state.jpg)
