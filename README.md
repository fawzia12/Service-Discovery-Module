# Chill Ghar - Service Discovery Module

Flutter implementation of the **Service Discovery** flow for the Chill Ghar home services app, covering service exploration, category/price filtering, and dynamic package selection.

## Demo

![Chill Ghar Service Discovery walkthrough](docs/demo/chill_ghar_demo.gif)

[Watch full screen recording (MP4)](docs/demo/chill_ghar_demo.mp4)

The walkthrough (recorded on iPhone 16, iOS 18.3) covers:
- Browsing home service categories, popular services, and recommended services on **Explore**
- Filtering by category and price range (`Under Rs 600`, `Rs 600 - 1,100`, `Rs 1,100+`) and sorting on **Service Listing**
- Viewing service details and switching between **Basic**, **Standard**, and **Premium** packages with live updates to total price and included items
- Adding a package to the cart, viewing the cart summary sheet, and using live search with empty-state reset

## Screenshots

| Explore Services (`/`) | Service Listing (`/services`) | Service Details (`/service/:id`) |
| :---: | :---: | :---: |
| ![Explore Services](docs/demo/screen_explore.png) | ![Service Listing](docs/demo/screen_listing.png) | ![Service Details](docs/demo/screen_details.png) |

## Tech Stack

- **Flutter & Dart** (`3.41.6` / `3.11.4`)
- **State management**: `flutter_riverpod` (`NotifierProvider`, `NotifierProvider.family`, computed filter/cart providers)
- **Navigation**: `go_router` (`/`, `/services`, `/service/:id`)
- **Data**: Local dummy catalog (7 categories, 9 services, 27 packages) with bundled `Poppins` font assets

## Project Structure

```text
lib/
  app.dart
  main.dart
  core/
    router/app_router.dart
    theme/app_colors.dart
    theme/app_theme.dart
    utils/currency_formatter.dart
  features/service_discovery/
    data/dummy_services_data.dart
    models/
      cart_item.dart
      home_service.dart
      service_category.dart
      service_package.dart
    providers/service_discovery_providers.dart
    screens/
      explore_services_screen.dart
      service_listing_screen.dart
      service_details_screen.dart
    widgets/
      cart_badge_button.dart
      category_tile.dart
      chill_search_bar.dart
      empty_services_view.dart
      package_option_card.dart
      popular_service_card.dart
      service_artwork.dart
      service_list_card.dart
```

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
