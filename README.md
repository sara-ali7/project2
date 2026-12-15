# Responsive Profile Screen

## About
A single-screen Flutter app that shows a personal profile with a header, about text, skills, projects and contact info. It adapts to narrow and wide screens, supports light and dark themes with a toggle in the AppBar, and is built from reusable custom widgets. All content is hardcoded.

## Screenshots
| Light mode | Dark mode |
|---|---|
| ![Light mode](screenshots/light_mode.png) | ![Dark mode](screenshots/dark_mode.png) |

## Widgets and Concepts Used
- **App and theming:** `MaterialApp`, `ThemeData`, `ColorScheme.fromSeed`, `TextTheme`, `ThemeMode`, Material 3
- **Responsive layout:** `LayoutBuilder` (breakpoint at 600 px), `ConstrainedBox`, `Expanded`, `SizedBox`
- **Layout and UI:** `Column`, `Row`, `Wrap`, `Card`, `Container`, `CircleAvatar`, `Chip`, `SingleChildScrollView`
- **Interaction:** `IconButton` theme toggle, `InkWell` tap to copy, `SnackBar`
- **Animation:** `AnimatedSwitcher` (theme icon), `AnimatedContainer` (header), `FadeTransition` (loading skeleton)
- **Accessibility:** `Semantics`, tooltips, 48 x 48 minimum touch targets
- **Custom reusable widgets:** `ProfileHeader`, `SectionCard`, `SkillChip`, `ProjectCard`, `ContactRow`, `SkeletonBox`
- **State:** `StatefulWidget` and `setState` for theme mode and loading state