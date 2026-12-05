I just created a new Flutter project from `https://github.com/hexakomp/hex-flutter-template.git` and kept it in frontend folder. the backend for my app is going to be python as of now keep it with sqlite, later on we will replace it
Help me bootstrap and customize this template for my new application:

- **Project / Package Name (snake_case)**: `[e.g. hexbase_tally]`
- **Display App Title**: `[e.g. Hexbase-Tally]`
- **App Tagline / Description**: `[Complete GST Ready Accounting Solement]`
- **Organization / Bundle ID Prefix:g. `g. com.acmelly]`
- **Target Platforms**: `[e.g. web, android, ios, windows]`
- **Local DB Fme**: `[e.g. tally_hexbase.db]`
- **API Base URL (if appl)**: `[e.g. https://api.tally.hexbase.in/api/v1]`
- **Primary Domain Entities / Features to Build**: `[e.g. Replace or extend the sample "entity" feature with Products and Orders]`

Please perform the following actions:
1. Update `pubspec.yaml` (`name`, `description`) and update all `package:hex_flutter_template/` imports in `test/` (and `lib/` if any) to the new package name.
2. Generate any missing platform runner directories for the target platforms (e.g. `flutter create . --project-name <package_name> --org <org>`) without overwriting existing `lib/`, `test/`, or `web/` customizations.
3. Update `lib/core/config/app_config.dart` (`databaseName`, `authSalt`, `apiBaseUrl`) and `lib/core/config/app_strings.dart` (`appTitle`, `appTagline`, `sidebarBrandName`, `sidebarBrandSubtitle`, and dashboard metric labels).
4. Update `web/index.html` and `web/manifest.json` with the new app title and description.
5. Update `lib/app.dart` (`HexApp` or rename if appropriate) and `lib/core/widgets/app_sidebar.dart` navigation items to match the new domain features.
6. Keep the existing clean architecture (`lib/core/` for shared services/theme/widgets and `lib/features/<feature>/` with a `<feature>.dart` barrel + `src/`). Use `lib/features/entity/` as the reference pattern when creating new features.
7. Run `flutter pub get`, `flutter analyze`, and `flutter test` after your changes and report the results.

no need to implement any tally feafor now just give a basic skeleton of the app, it should have a login page, dashboard page, settings page, and a page for each entity, it should have a sidebar to navigate between the pages, the sidebar should have a logo of hexbase and the app name and tagline, the sidebar should have a list of navigation items, the navigation items should be products, orders, customers, invoices, settingsture 