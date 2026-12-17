# Maze Runner — India Edition

A polished, offline-first Flutter maze puzzle game with **7 Modes** (54+ levels + **Daily Challenge**), **3 Realistic 3D Desi Theme Packs** (`Banaras Gali`, `Gully Cricket`, `Mithai Run`), **EN / हिंदी** language toggle, Coins & **Time Freeze** power-up, WhatsApp challenge sharing, haptic feedback, and Lottie celebrations.

## Realistic Desi 3D Sprite Packs Included

- **Banaras Gali**: `assets/images/diya.png` → `assets/images/temple.png`
- **Gully Cricket**: `assets/images/cricket_bat.png` → `assets/images/cricket_trophy.png`
- **Mithai Run**: `assets/images/laddu.png` → `assets/images/thali.png`
- Plus Classic favorites: **Pup & Bone**, **Kitty & Fish**, **Playful Ball**.

## Run & Test Locally

```bash
flutter pub get
flutter test
flutter run
```

## Google Play Store Publish Checklist

1. **Generate Upload Keystore** (once):
   ```bash
   keytool -genkey -v -keystore android/upload-keystore.jks \
     -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. **Create `android/key.properties`** (never commit to Git):
   ```properties
   storePassword=YOUR_STORE_PASSWORD
   keyPassword=YOUR_KEY_PASSWORD
   keyAlias=upload
   storeFile=upload-keystore.jks
   ```
3. **Bump version** in `pubspec.yaml` (e.g. `1.0.0+5` → `1.0.0+6` for updates).
4. **Build App Bundle**:
   ```bash
   flutter build appbundle --release
   ```
   Output: `build/app/outputs/bundle/release/app-release.aab`
5. **Play Console**: Upload `assets/images/logo.png` (512×512) as store icon and mark Data Safety as **No data collected / No data shared**.
