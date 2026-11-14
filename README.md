# 🛠️ Mirrors Admin

The **back-office app** for the SH&M Mirrors Store. It lets the shop owner manage incoming orders in real time and see exactly what needs to be produced, built with **Flutter**, **Bloc (Cubit)** and **Cloud Firestore**.

It is the second half of a two-app system: customers place orders in **[SH&M Mirrors Store](../mirrors-store-app)**, and this app reads and updates the same Firestore `orders` collection.

## 📸 App Showcase

### Manage every order in real time
![Order management](docs/screenshots/01-orders.jpg)

### Production planner & settings
![Production planner and settings](docs/screenshots/02-production.jpg)

---

## ✨ Features

### 📋 Order management
- **Live orders list**, streamed from Firestore, so new orders appear instantly with no refresh.
- **Status filter bar with live counts** per status (Received, Deposit confirmed, Preparing, Shipping, Delivered, Cancelled).
- Order cards with customer, items, totals, deposit paid and remaining balance.
- **One-tap contact:** call the customer or open a **WhatsApp chat pre-filled** with their name and order number (Egyptian numbers are normalised to the international format).
- **Confirm deposit** with a single action, or change the order to any status from a bottom sheet.

### 🏭 Production planner
- Aggregates every order that is **deposit-confirmed or in preparation** into one production list.
- Items are grouped by **category + sub-category + dimensions** and summed across orders, so the workshop sees "how many of each size to make", sorted by quantity.
- Each line keeps the **list of related order IDs**, and the screen shows total units and the number of active orders.
- **Share the production summary on WhatsApp** in one tap, as a formatted message listing each size, type and quantity, ready to send to the workshop.

### ⚙️ Settings
- Arabic / English (RTL) and light / dark themes, persisted locally.

---

## 🛠️ Tech Stack

| Area | Choice |
|---|---|
| Framework | Flutter |
| State management | **flutter_bloc** (Cubit) |
| Navigation | **go_router** |
| Backend | **Cloud Firestore** (real-time `snapshots()` streams) |
| Contact | `url_launcher` (phone call and WhatsApp deep links) |
| Localisation | Flutter `gen-l10n` (`.arb`, Arabic + English) |
| Persistence | `shared_preferences` |

---

## 🏗️ Architecture

```
lib/
├── core/            # Routing, theme, colours, WhatsApp / call helper, snackbars
├── data/
│   ├── models/      # MirrorUiModel, CartItemModel, OrderUiModel, ProductionItemSummary
│   └── services/
│       ├── orders_firestore_service.dart       # Stream orders, update status
│       └── production_aggregation_service.dart # Pure aggregation logic
├── l10n/            # ARB files + generated localisations (ar / en)
└── presentation/
    ├── admin/       # Orders screen + card, filter bar, status sheet widgets
    ├── production/  # Production screen + item card
    └── manager/     # App settings cubit
```

**Design decisions**
- **Production aggregation is a pure service** (`ProductionAggregationService`) with no Flutter or Firebase dependency, so it is easy to unit test.
- **Shared data contract:** the order models match the customer app's JSON, so both apps can evolve against the same Firestore schema.
- **Streams, not polling:** the UI is driven by `StreamBuilder` on Firestore snapshots.

---

## 🚀 Getting Started

**Prerequisites:** Flutter SDK and the same Firebase project used by the store app.

```bash
git clone https://github.com/shimaakhaled1410-hue/mirrors-admin-app.git
cd mirrors-admin-app
flutter pub get
flutter run
```

Connect your own Firebase project with `flutterfire configure`.

---

## 👩‍💻 Author

**Shimaa Khaled**, Flutter Developer
[GitHub](https://github.com/shimaakhaled1410-hue)