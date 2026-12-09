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
| Member                      | Contribution                                                        |
|-----------------------------|---------------------------------------------------------------------|
| Ron Miguel R. Garcia        | Recipe Detail screen, Hive caching, offline banner                  |
| Eureka Yoj Bernabe          | Favorites and Loading Screen                                        |
| Tristan Paolo C. De Castro  | Homepage Screen, Navigation, Riverpod setup, API service, APK build |

## How to run

Install Flutter, then run these commands from the project directory:

```bash
flutter pub get
flutter run
```

## Screenshots

<table>
  <tr>
    <th scope="col" align="center">Home</th>
    <th scope="col" align="center">Recipe Details</th>
    <th scope="col" align="center">Favorites</th>
  </tr>
  <tr>
    <td align="center">
      <img src="screenshots/homepage.jpg" width="200" alt="Home screen"><br>
    </td>
    <td align="center">
      <img src="screenshots/recipe-details.jpg" width="200" alt="Recipe details"><br>
    </td>
    <td align="center">
      <img src="screenshots/favorites.jpg" width="200" alt="Favorites"><br>
    </td>
  </tr>
  <tr>
    <th scope="col" align="center">Offline Mode</th>
    <th scope="col" align="center">Loading Screen</th>
    <th scope="col" align="center">Error State</th>
  </tr>
  <tr>
    <td align="center">
      <img src="screenshots/offline-mode.jpg" width="200" alt="Offline mode"><br>
    </td>
    <td align="center">
      <img src="screenshots/loading-screen.jpg" width="200" alt="Loading screen"><br>
    </td>
    <td align="center">
      <img src="screenshots/error-state.jpg" width="200" alt="Error state"><br>
    </td>
  </tr>
</table>