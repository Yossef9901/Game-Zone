# GameZone – Gaming Store

GameZone is an Android-first Flutter university project for browsing live Steam discounts. Users can search and sort the featured deals, inspect prices and ratings, save favorites, and try a local checkout. The store keeps its original dark navy and purple palette and includes a light theme.

## Screenshots

These screenshots show the Android release build running with live CheapShark data.

| Dark mode | Light mode |
| --- | --- |
| <img src="docs/screenshots/home-dark.png" alt="GameZone Steam catalog in dark mode" width="255"> | <img src="docs/screenshots/home-light.png" alt="GameZone Steam catalog in light mode" width="255"> |

[Dark game details](docs/screenshots/details-dark.png) · [Light sign-in](docs/screenshots/sign-in-light.png) · [Light order confirmation](docs/screenshots/order-confirmed-light.png) · [Landscape with large text](docs/screenshots/landscape-large-text.png) · [Verification notes](PROJECT_REQUIREMENTS_AUDIT.md)

## Run and test

Use Flutter 3.47.7 with Dart 3.13.5 or a compatible newer SDK. Install the Android SDK and start an emulator or connect a phone with USB debugging enabled.

```sh
flutter doctor
flutter pub get
flutter devices
flutter run -d <android-device-id>
dart format lib test
flutter analyze
flutter test
flutter build apk --release
```

The release build is written to `build/app/outputs/flutter-apk/app-release.apk`. This application uses debug signing for the university APK. To update an existing installation, the signing keys must match. Production distribution would need a project-owned release key and application ID. Keep signing keys and credentials outside Git.

## Features and limits

- Sign in using a sample email such as `student@example.com` and a sample password of at least six characters, or select **Continue as guest**. The form validates locally and the app stores only the email or explicit guest marker. There is no account service, identity verification, or password persistence.
- Browse live Steam deals with USD prices, discount badges, thumbnails, and available Steam or Metacritic ratings. Search the current catalog and sort by price or discount.
- Save or remove favorites, add one cart entry per CheapShark game ID, and view the total. Saved favorites and cart entries are snapshots of the deals and belong to this installation.
- Checkout asks for confirmation and clears the local cart on confirmation. No order is sent, and the app collects no payment details and charges no money.
- Profile contains the **Dark mode** switch. Dark is the first-run default. The current choice survives closing the app and logging out. Logout clears only the session.
- Pull down to fetch fresh deals with a native `RefreshIndicator`. `AlwaysScrollableScrollPhysics` makes the gesture work even with a short or empty catalog. Refresh preserves the active search and sort, favorites, and cart. If refresh fails, existing deals remain visible and the store offers Retry.

## Dependencies

| Direct dependency | Purpose |
| --- | --- |
| Flutter SDK | Material 3, widgets, images, and rendering |
| `dio` 5.11.1 | GET requests, timeouts, and typed transport errors |
| `go_router` 18.2.0 | Named declarative routes, session redirects, and tab stacks |
| `provider` 6.1.6 | App state through `ChangeNotifier` |
| `shared_preferences` 2.5.6 | Local session, favorites, cart, and selected theme |
| `flutter_test` and `flutter_lints` 6.0.0 | SDK test tooling and Dart lint rules |

## CheapShark and Dio

The service uses Dio to GET `/api/1.0/deals` with `storeID=1`, `pageNumber=0`, and `pageSize=30`. CheapShark requires no API key. Dio decodes JSON responses and applies an 8-second connection timeout and a 12-second receive timeout. `Game.fromJson` converts valid records into typed models, including string prices; malformed individual records are skipped, and a malformed response is shown as an error. [CheapShark API documentation](https://apidocs.cheapshark.com/)

`DioException` carries the failure type and, when available, the HTTP response. `ApiService` turns offline connection errors, the two timeouts, HTTP 429, server errors, and unexpected data into separate user messages. `GamesProvider.refresh()` saves the request Future before starting the load, so simultaneous callers wait for the same request. Loading, error, retry, and empty states are rendered from the provider.

The catalog intentionally displays at most 30 featured Steam deals. CheapShark supports more pages, but this screen is a curated feed and its local search and sort apply to that feed. One bounded request keeps the scope clear for users and for the practical assignment.

## Navigation and state

`MaterialApp.router` uses the configuration in `lib/routes/app_router.dart`. The router starts at Splash while local preferences load, then `redirect` sends signed-out users to Login and permits a saved sign-in or an explicit guest session into the store. Logout updates the same session notifier and sends the user back to Login. The stateful shell keeps each bottom tab's navigation and scroll state. The named details route receives a typed `Game` through `extra` and checks its game ID against the URL. A direct details URL without that object shows a recovery screen.

Provider was retained because its existing `ChangeNotifier` stores already correspond to the app's responsibilities. The UI can subscribe through context, unit tests can instantiate providers directly, and the app needs only a few shared values and two simple asynchronous services. Riverpod is a valid option for more complex dependency graphs and state compositions. For this assignment, keeping Provider avoids a migration, preserves the existing flows, and keeps the practical exam examples independent of code generation or additional architecture.

`MultiProvider` exposes the stores above the router. `GamesProvider` asks `ApiService` for `List<Game>`, filters and sorts a working list, then calls `notifyListeners()`. `FavoritesProvider` and `CartProvider` update shared collections and serialize game snapshots through `StorageService`. `SessionProvider` restores and changes the router's session state. `ThemeProvider` restores a stored boolean and drives `MaterialApp.router.themeMode`. Widgets use `context.watch` when rendered values must update, `Consumer` to rebuild a narrow region such as the cart badge, and `context.read` inside button callbacks.

Cards and read-only views can be `StatelessWidget` even when they watch a provider. `StatefulWidget` owns local state such as the login form's controller and password visibility, the catalog's search controller, or a checkout operation. The state owning a controller disposes it when removed.

## Source layout

| Path | Responsibility |
| --- | --- |
| `lib/main.dart` | Startup, providers, router, and session/theme restoration |
| `lib/routes/` | Named routes, authentication guard, tab shell configuration |
| `lib/models/` | Typed game and price data |
| `lib/services/` | CheapShark requests and local preferences |
| `lib/providers/` | Catalog, session, theme, favorites, and cart state |
| `lib/screens/` and `lib/widgets/` | Screens, reusable controls, and game cards |
| `lib/utils/app_theme.dart` | Light and dark Material 3 styles and brand colors |
| `assets/images/gamezone_logo.png` | Original GameZone controller artwork, bundled by `pubspec.yaml` and rendered with `Image.asset`. Deal thumbnails use `Image.network` with the local image as a fallback. |
| `test/` | Tests for navigation, validation, networking, persistence, responsive layouts, and shopping |
| `docs/screenshots/` | Emulator captures when available |

## University submission

Read the [Egyptian Arabic study guide](STUDY_GUIDE_AR.md) and [requirements audit](PROJECT_REQUIREMENTS_AUDIT.md). The existing Git remote points to the course starter. A GameZone-specific public repository and release link are pending.

To publish, create an empty public GameZone repository in your GitHub account. Keep the course remote and add your new repository as a second remote:

```sh
git remote add submission https://github.com/YOUR-ACCOUNT/gamezone.git
git push -u submission HEAD:main
```

Then create a GitHub Release for the final commit and upload `app-release.apk`. Update this README with the actual repository and release links after publishing.
