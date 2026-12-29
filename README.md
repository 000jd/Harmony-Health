<h1 align="center">Harmony Health</h1>

<p align="center">
  <b>A UI-focused Flutter showcase of a premium health-insurance mobile app.</b><br/>
  23 interactive screens · Static local data · No backend
</p>

<p align="center">
  <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-3.41-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter 3.41" /></a>
  <a href="https://dart.dev"><img src="https://img.shields.io/badge/Dart-3.11%2B-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart 3.11+" /></a>
  <a href="https://m3.material.io"><img src="https://img.shields.io/badge/Material_3-757575?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android" />
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white" alt="iOS" />
  <img src="https://img.shields.io/badge/Web-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Web" />
  <img src="https://img.shields.io/badge/UI%20Showcase-F06A33?style=for-the-badge" alt="UI showcase" />
  <img src="https://img.shields.io/badge/No%20Backend-18181B?style=for-the-badge" alt="No backend" />
</p>

<p align="center">
  <img src="demo/00-overview.jpg" alt="Harmony Health — 23-screen overview" width="100%" />
</p>

## What This Is

**Harmony Health is a UI-focused Flutter project** — a visual showcase and interaction prototype of a premium health-insurance mobile app. It recreates a complete 23-screen product experience: home dashboard, hospital finder, claims, premiums and payments, rewards, e-Cards, events, teleconsult, chat and account settings.

The focus is entirely on **frontend craft** — layout, typography, custom artwork, motion and interactive flows. Screens are driven by static mock data in `lib/data/app_data.dart` and bundled assets, with **no backend, API, authentication, real payments or persistence**. It is not a production insurance app.

## Highlights

- **Home** — glossy hero header, claims banner, upcoming premiums, service shortcuts, Events posters, wide e-Cards and the Latest Teleconsult panel.
- **Hospitals** — split map/list view, full map with tappable markers, hospital detail and directions sheet.
- **Care flows** — claims tracking, premium payments, wallet top-up, statements, event registration, e-Card management, doctor chat and a live teleconsult video call.
- **Account** — rewards redemption, insurance policy, payment methods, help & support and notification settings.
- **Local-first** — all photography, custom artwork and Plus Jakarta Sans font weights are bundled in `assets/`.

## Screens

<p align="center"><sub>Captured from the release web build at 390 × 844 @2× · Full-size files in <a href="demo/README.md"><code>demo/</code></a></sub></p>

| <b>Home</b> | <b>Home · Services & Events</b> | <b>Home · Events & e-Cards</b> | <b>Home · e-Cards & Teleconsult</b> |
|:---:|:---:|:---:|:---:|
| <img src="demo/01-home.png" alt="Home" width="200" /> | <img src="demo/02-home-services-events.png" alt="Home — services and events" width="200" /> | <img src="demo/03-home-events-ecards.png" alt="Home — events and e-Cards" width="200" /> | <img src="demo/04-home-ecards-teleconsult.png" alt="Home — e-Cards and teleconsult" width="200" /> |

| <b>Hospitals · List</b> | <b>Hospitals · Map</b> | <b>Hospital Detail</b> | <b>Directions Sheet</b> |
|:---:|:---:|:---:|:---:|
| <img src="demo/05-hospitals-list.png" alt="Hospitals list view" width="200" /> | <img src="demo/06-hospitals-map.png" alt="Hospitals map view" width="200" /> | <img src="demo/07-hospital-detail.png" alt="Hospital detail" width="200" /> | <img src="demo/08-hospital-directions-sheet.png" alt="Hospital directions" width="200" /> |

| <b>Claims</b> | <b>Claim Detail</b> | <b>Upcoming Premiums</b> | <b>Payment Sheet</b> |
|:---:|:---:|:---:|:---:|
| <img src="demo/09-claims.png" alt="Claims" width="200" /> | <img src="demo/10-claim-detail.png" alt="Claim detail" width="200" /> | <img src="demo/11-premium.png" alt="Upcoming premiums" width="200" /> | <img src="demo/12-payment-sheet.png" alt="Payment sheet" width="200" /> |

| <b>Rewards</b> | <b>More / Account</b> | <b>Insurance Policy</b> | <b>Events</b> |
|:---:|:---:|:---:|:---:|
| <img src="demo/13-rewards.png" alt="Rewards" width="200" /> | <img src="demo/14-more.png" alt="More and account" width="200" /> | <img src="demo/15-insurance-policy-sheet.png" alt="Insurance policy" width="200" /> | <img src="demo/16-events.png" alt="Events" width="200" /> |

| <b>Event Detail</b> | <b>e-Cards</b> | <b>Teleconsult</b> | <b>Video Call</b> |
|:---:|:---:|:---:|:---:|
| <img src="demo/17-event-detail.png" alt="Event detail" width="200" /> | <img src="demo/18-ecards.png" alt="e-Cards" width="200" /> | <img src="demo/19-teleconsult.png" alt="Teleconsult" width="200" /> | <img src="demo/20-teleconsult-video-call.png" alt="Teleconsult video call" width="200" /> |

| <b>Doctor Chat</b> | <b>Wallet Top Up</b> | <b>Statements</b> | <b>Run It Yourself</b> |
|:---:|:---:|:---:|:---:|
| <img src="demo/21-doctor-chat.png" alt="Doctor chat" width="200" /> | <img src="demo/22-top-up.png" alt="Wallet top up" width="200" /> | <img src="demo/23-statements.png" alt="Statements" width="200" /> | <br/>`flutter run -d chrome`<br/><br/>[Quick start ↓](#quick-start) |

## Quick Start

Requires **Flutter 3.41+** (Dart 3.11+).

```bash
flutter pub get
flutter run -d chrome        # or an Android / iOS device
```

<details>
<summary><b>Deep links (web)</b></summary>

- `/#/hospitals?view=list` · `/#/hospitals?view=map`
- `/#/hospitals/harmony-general`
- `/#/premium` · `/#/claims` · `/#/rewards` · `/#/more`
- `/#/events` · `/#/ecards` · `/#/teleconsult` · `/#/chat` · `/#/top-up` · `/#/statements`

</details>

## Project Structure

```text
lib/
├── data/      Static mock data (no backend)
├── models/    Domain models
├── screens/   Feature screens
├── theme/     Design tokens, typography and theme
└── widgets/   Shared components
assets/
├── fonts/     Plus Jakarta Sans (400–800)
└── images/    Bundled photography and artwork
demo/          23 captured screens + overview sheet
```

## Verify

```bash
flutter analyze
flutter test
flutter build web --release
```

The widget test suite covers the reference screens, navigation, hospital view switching, payments, claims, rewards, e-Cards, events, top-up, teleconsult video call and doctor chat.

<p align="center">
  <sub>Built with Flutter · Frontend-only UI showcase · <a href="demo/README.md">Screenshot index</a></sub>
</p>
