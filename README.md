<div align="center">

# Chill Ghar — Service Discovery Module

**Home Services Booking UI & Architecture Assessment in Flutter**

![Flutter](https://img.shields.io/badge/Flutter-3.41.6-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11.4-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Riverpod](https://img.shields.io/badge/State-Riverpod-5B3DF5?style=for-the-badge)
![GoRouter](https://img.shields.io/badge/Navigation-GoRouter-19152F?style=for-the-badge)

*Inspired by the Chill Ghar mobile app design system — built with clean feature-first architecture, Riverpod reactive state, GoRouter declarative navigation, and local dummy data.*

</div>

---

## Live Demo Walkthrough

<table>
  <tr>
    <td width="300" align="center" valign="top">
      <a href="docs/demo/chill_ghar_demo.mp4">
        <img src="docs/demo/chill_ghar_demo.gif" alt="Chill Ghar Service Discovery Demo" width="260" />
      </a>
      <br />
      <br />
      <a href="docs/demo/chill_ghar_demo.mp4">
        <img src="https://img.shields.io/badge/%E2%96%B6%20Watch%20Full%20HD%20Video-MP4%20(56s)-5B3DF5?style=for-the-badge" alt="Watch Full Demo MP4" />
      </a>
    </td>
    <td valign="top">
      <h3>What the Walkthrough Demonstrates</h3>
      <p>Recorded live on <strong>iPhone 16 (iOS 18.3 Simulator)</strong>, showcasing the end-to-end connected 3-screen flow:</p>
      <table>
        <thead>
          <tr>
            <th>Flow Step</th>
            <th>What Happens</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td><strong>1. Explore Services</strong></td>
            <td>Displays location header, live cart badge, instant search bar, urgent booking banner, 7 home service categories, <em>Popular services</em> carousel, and <em>Recommended for you</em> cards.</td>
          </tr>
          <tr>
            <td><strong>2. Category &amp; Listing</strong></td>
            <td>Tapping a category (e.g., <em>Cleaning</em>) opens Service Listing with active category pills, price-range filters (<code>Under Rs 600</code>, <code>Rs 600 - 1,100</code>, <code>Rs 1,100+</code>), and sorting (<code>Low to High</code>, <code>High to Low</code>, <code>Top Rated</code>).</td>
          </tr>
          <tr>
            <td><strong>3. Service Details &amp; Packages</strong></td>
            <td>Displays the <code>#EEEAFE</code> hero visual, ratings, duration, service description, and selectable <strong>Basic</strong>, <strong>Standard</strong>, and <strong>Premium</strong> package tiers.</td>
          </tr>
          <tr>
            <td><strong>4. Dynamic Pricing &amp; Highlights</strong></td>
            <td>Switching packages smoothly updates both the sticky bottom <strong>Total (<code>Rs</code>)</strong> price and the <strong>What is included</strong> checklist per tier without layout jumps.</td>
          </tr>
          <tr>
            <td><strong>5. Add to Cart &amp; Live Search</strong></td>
            <td>Adding a package increments the cart badge, displays an auto-dismissing SnackBar with <em>View cart</em> preview sheet, and live search handles matching results + empty states with reset.</td>
          </tr>
        </tbody>
      </table>
    </td>
  </tr>
</table>

---

## Screen Showcase

<table>
  <tr>
    <td align="center" width="33%">
      <strong>1. Explore Services (<code>/</code>)</strong><br /><br />
      <img src="docs/demo/screen_explore.png" alt="Explore Services Screen" width="240" /><br /><br />
      <sub>Categories grid, search bar, promo banner, Popular &amp; Recommended cards with starting prices.</sub>
    </td>
    <td align="center" width="33%">
      <strong>2. Service Listing (<code>/services</code>)</strong><br /><br />
      <img src="docs/demo/screen_listing.png" alt="Service Listing Screen" width="240" /><br /><br />
      <sub>Category filtering, live keyword search, price-range chips, sort menu, and empty-results reset.</sub>
    </td>
    <td align="center" width="33%">
      <strong>3. Service Details (<code>/service/:id</code>)</strong><br /><br />
      <img src="docs/demo/screen_details.png" alt="Service Details Screen" width="240" /><br /><br />
      <sub>Hero artwork, service info, Basic/Standard/Premium selection, per-package inclusions &amp; dynamic total.</sub>
    </td>
  </tr>
</table>

---

## Architecture & Project Structure

```text
lib/
├── app.dart                                         # Root MaterialApp.router wired to Riverpod + GoRouter
├── main.dart                                        # ProviderScope entry point
├── core/
│   ├── router/app_router.dart                       # Declarative routes: '/', '/services', '/service/:id'
│   ├── theme/app_colors.dart                        # Chill Ghar palette (#5B3DF5, #EEEAFE, #19152F)
│   ├── theme/app_theme.dart                         # Material 3 theme with bundled Poppins typography
│   └── utils/currency_formatter.dart                # PKR currency formatter ('Rs 1,200')
└── features/service_discovery/
    ├── data/dummy_services_data.dart                # 7 categories, 9 services, 27 package tiers
    ├── models/                                      # HomeService, ServiceCategory, ServicePackage, CartItem
    ├── providers/service_discovery_providers.dart   # Riverpod Notifier & filtered/cart providers
    ├── screens/
    │   ├── explore_services_screen.dart
    │   ├── service_listing_screen.dart
    │   └── service_details_screen.dart
    └── widgets/                                     # Reusable UI components (cards, search, badges, empty state)
```

---

## Design Tokens

| Token | Value | Usage |
| :--- | :--- | :--- |
| Primary Purple | `#5B3DF5` | Primary CTAs, active chips, selected package borders & radio indicators |
| Light Purple | `#EEEAFE` | Hero artwork backdrop, category icon tiles, badges |
| Dark Navy | `#19152F` | Headings, package titles, total price |
| Secondary Text | `#777286` | Subtitles, metadata, package feature descriptions |
| Typography | `Poppins` | Bundled locally in `assets/fonts/` (`400`, `500`, `600`, `700`) |

---

## Running & Testing Locally

```bash
# Install dependencies
flutter pub get

# Static analysis
flutter analyze

# Run widget & flow tests (5/5 passing)
flutter test

# Run on device or simulator
flutter run
```
