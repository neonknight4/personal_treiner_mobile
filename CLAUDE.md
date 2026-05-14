# personal_trainer_mobile — Claude Instructions

## Project

Flutter mobile app (Android + iOS) za **PersonalTrainer** Jakarta EE backend.
Backend živi u `/home/mihailo-jankovic/NetBeansProjects/PersonalTrainer`.

Izvedena iz `starter_core_mobile`. Svi nasleđeni auth/user-management ekrani i servisi su aktivni.

## Commands

```bash
flutter pub get          # install deps
flutter analyze          # static analysis (must be clean before commit)
flutter run              # run on connected device/emulator
flutter build apk        # Android release
flutter build ios        # iOS release
```

## Tech Stack

- Flutter 3.x, Dart >=3.0.0
- `google_fonts` — Inter (body) + JetBrainsMono (labels/mono)
- `dio` — HTTP client with Bearer token interceptor + auto-refresh
- `shared_preferences` — role, fullName, userId, onboarding state
- `flutter_secure_storage` — access token + refresh token (Keystore/Keychain)
- `cached_network_image` — avatar caching; `CachedNetworkImage.evictFromCache()` on upload/delete
- `image_picker` — avatar upload

## Project Structure

```
lib/
  main.dart                        ← StatefulWidget root, login/logout state
  config.dart                      ← API base URL
  theme/
    app_theme.dart                 ← AppColors, AppTheme (admin dark / user lighter)
    app_tokens.dart                ← AppSpacing, AppRadius, AppType, AppShadow
  widgets/
    role_colors.dart               ← RoleColors, RoleColorsProvider (InheritedWidget)
    common.dart                    ← StatCard, ListRow, SurfaceCard, EmptyState...
  services/
    auth_service.dart              ← Singleton: token/role/onboarded; updateTokenPair()
    api_service.dart               ← Singleton: Dio client, all API calls; auto-refresh
  models/
    user.dart                      ← User model with fromJson/toJson
    -- Phase 1 modeli (dodati):
    exercise.dart
    workout_template.dart
    program.dart
    workout_log.dart
    body_measurement.dart
  screens/
    index_screen.dart              ← Landing
    onboarding_screen.dart         ← 3-step onboarding
    login_screen.dart              ← Login form
    complete_profile_screen.dart   ← Force password change on first login
    shell_screen.dart              ← Bottom nav shell (IndexedStack)
    auth/
      register_screen.dart         ← Self-registration
    admin/                         ← Trainer (ADMIN) ekrani
      dashboard_screen.dart        ← Trainer dashboard
      users_screen.dart            ← Lista klijenata
      edit_user_screen.dart        ← Kreiranje/edit klijenta
      user_detail_screen.dart      ← Klijent detalj
      audit_log_screen.dart        ← Audit log
      settings_screen.dart         ← App settings
      -- Phase 1 (dodati):
      exercises_screen.dart        ← Biblioteka vežbi
      exercise_form_screen.dart    ← Kreiranje/edit vežbe
      workouts_screen.dart         ← Workout šabloni
      workout_form_screen.dart     ← Kreiranje/edit workout šablona
      programs_screen.dart         ← Programi
      program_form_screen.dart     ← Kreiranje/edit programa
      client_progress_screen.dart  ← Pregled napretka klijenta (merenja + lozi)
    user/                          ← Klijent (REGULAR_USER) ekrani
      home_screen.dart             ← Početna: tekući dan programa
      -- Phase 1 (dodati):
      my_program_screen.dart       ← Aktivni program klijenta
      log_workout_screen.dart      ← Logovanje treninga
      measurements_screen.dart     ← Unos i pregled telesnih mera
    shared/
      profile_screen.dart          ← Profil pregled
      profile_edit_screen.dart     ← Edit profila + lozinka + avatar
      access_denied_screen.dart    ← 403 ekran
```

## Design Rules

**Nikad hardcode boje, spacing, ili radius.** Uvek koristiti tokene:
```dart
color: RoleColorsProvider.of(context).accent   // ✓
color: const Color(0xFF8B7FE8)                 // ✗

padding: EdgeInsets.all(AppSpacing.lg)         // ✓
padding: EdgeInsets.all(16)                    // ✗
```

Tri role — superadmin (purple), admin/trener (indigo), user/klijent (teal).
Sve boje pristupati preko `RoleColorsProvider.of(context)` (InheritedWidget — wraps `MaterialApp`).
`AppType.monoLabel` i `AppType.monoTiny` su getteri (GoogleFonts — not const).

## API — Backend

Base URL konfigurisana u `lib/config.dart`. Default za Android emulator: `http://10.0.2.2:8081/api`.
Dev run (Chrome): `flutter run -d chrome --dart-define=API_URL=http://localhost:8081/api`

**Dev credentials:** `trainer@example.com` / `Admin1234!` (ADMIN/trener)

**Login field:** backend expects `identifier` (email or username).

**Response format:**
```json
{ "ok": true,  "data": { ... } }
{ "ok": false, "error": "message" }
```

**Auth:** Bearer token u `Authorization: Bearer <token>` (Dio interceptor).
**Refresh:** `POST /api/auth/refresh` sa `{ "refreshToken": "..." }` — oba tokena se rotiraju.

### Nasleđeni endpoint map (starter-core)

| Method | Path | Purpose |
|--------|------|---------|
| POST | `/api/auth/login` | Login → `{ token, refreshToken, role, mustChangePassword, user }` |
| DELETE | `/api/auth/logout` | Logout |
| POST | `/api/auth/refresh` | Refresh — vraća novi `token` + novi `refreshToken` |
| GET | `/api/me` | Current user profil |
| PUT | `/api/me/fullname` | Update name |
| PUT | `/api/me/email` | Update email |
| PUT | `/api/me/password` | Change password: `{ currentPassword, newPassword }` |
| POST | `/api/me/avatar` | Upload avatar (multipart, max 2MB) |
| DELETE | `/api/me/avatar` | Delete avatar |
| GET | `/api/avatar/{userId}` | Avatar slika (public) |
| GET | `/api/admin/dashboard` | Stats |
| GET | `/api/admin/users` | Lista korisnika/klijenata: `?search=&role=&status=&page=&size=` |
| POST | `/api/admin/users` | Kreiranje klijenta (trainer_id auto-assign) |
| GET | `/api/admin/users/{id}` | Klijent detalj |
| PUT | `/api/admin/users/{id}` | Update |
| POST | `/api/admin/users/{id}/activate` | Aktivacija |
| POST | `/api/admin/users/{id}/deactivate` | Deaktivacija |
| POST | `/api/admin/users/{id}/reset-password` | Reset lozinke: `{ newPassword }` |
| POST | `/api/admin/users/{id}/unlock` | Ukloni lockout |
| DELETE | `/api/admin/users/{id}` | Brisanje |
| GET | `/api/admin/audit-log` | Audit log: `?page=&size=&eventType=` |
| GET | `/api/admin/settings` | App settings |
| PUT | `/api/admin/settings` | Update settings |
| POST | `/api/auth/register` | Self-registracija (public) → `{ requiresVerification }` |

### Phase 1 domenski endpointi (dodati po implementaciji)

| Method | Path | Purpose |
|--------|------|---------|
| GET/POST | `/api/exercises` | Biblioteka vežbi (trener) |
| GET/PUT/DELETE | `/api/exercises/{id}` | Vežba detalj |
| GET/POST | `/api/trainer/workouts` | Workout šabloni trenera |
| GET/PUT/DELETE | `/api/trainer/workouts/{id}` | Workout šablon detalj |
| GET/POST | `/api/trainer/programs` | Programi trenera |
| GET/PUT/DELETE | `/api/trainer/programs/{id}` | Program detalj |
| GET/POST | `/api/trainer/clients/{id}/programs` | Dodela programa klijentu |
| GET/POST | `/api/me/workouts` | Log treninga klijenta |
| GET | `/api/me/workouts/{id}` | Workout log detalj |
| GET/POST | `/api/me/measurements` | Telesne mere klijenta |
| GET | `/api/me/measurements/latest` | Poslednje mere |
| GET | `/api/me/programs/active` | Aktivni program klijenta |
| GET | `/api/trainer/clients/{id}/workouts` | Treneru: logovi klijenta |
| GET | `/api/trainer/clients/{id}/measurements` | Treneru: mere klijenta |

## Navigation Flow

```
Index → (first time) Onboarding → Login → Shell
Index → (returning + token valid) → Shell directly

Shell (SUPERADMIN): [Dashboard] [Klijenti] [Audit log] [Podešavanja] [Profil]
Shell (ADMIN/trener): [Dashboard] [Klijenti] [Vežbe] [Programi] [Profil]
Shell (REGULAR_USER/klijent): [Program] [Trening] [Mere] [Profil]
```

## Error handling

`lib/services/api_errors.dart` — `friendlyError(e)` mapuje sve caught objekte na srpski string.
Koristiti u svakom `catch` bloku:
```dart
} catch (e) {
  setState(() { _error = friendlyError(e); _loading = false; });
}
```

## Patterns — common pitfalls

- `TapGestureRecognizer` u `TextSpan` → čuvati kao field, dispose u `dispose()`
- `TextEditingController` za dialog → `ctrl.dispose()` odmah posle `await showDialog()`
- `setState` u `catch` → uvek `if (mounted) setState(...)`
- Token refresh race: `_refreshing` guard u Dio interceptoru — simultani 401-ovi ne okidaju dvostruki refresh
- `updateTokenPair(token, refreshToken)` — čuva oba tokena na refresh (oba se rotiraju V017)
