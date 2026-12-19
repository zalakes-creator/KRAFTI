# KRAFTI (Flutter,Android)
Build trigger
Requires Flutter >= 3.27 (Dart >= 3.3).

## Setup
```
cd krafti_app
./setup.sh        # runs flutter create (android), adds the AdMob APP ID + permissions to AndroidManifest, pub get, analyze
flutter run       # debug build -> Google TEST ads
flutter build appbundle --release   # release build -> your LIVE ad units
```
The AdMob APP ID (ca-app-pub-9264955306779498~5408025608) and the 4 ad unit IDs are already wired in
(`setup.sh`, `lib/core/ad_service.dart`).

## What is real, what is demo
Real: UI, navigation, AdMob (banner / interstitial every 8 screen changes / rewarded / native in lists),
Pro removes all ads, calls + WhatsApp links, camera, language/currency, local persistence.
Demo (needs a backend): photo AI diagnosis, order matching/tracking, payments, Pro purchase, accounts.

## Next steps to go live
1. Backend (Firebase or Supabase): accounts, orders, pros, products.
2. Server endpoint that calls the Claude API for photo diagnosis (never ship an API key in the app).
3. `in_app_purchase` for the Pro subscription (Google Play Billing is mandatory for digital goods); call `AppState.instance.setPro(true)` only after the purchase is verified.
4. OpenStreetMap for live tracking; Stripe/CMI/PayPal for service payments.
5. Privacy policy + Data safety form (ads, camera, location) before publishing.

## Map (OpenStreetMap — no API key)
Pros tab → "الخريطة": real OSM map at the client's GPS position; after accept the pro marker moves, with Call and WhatsApp buttons.
Pass `proStream` (Stream<LatLng> of the pro's real GPS from your backend) to `LiveMapPage`; without it a simulated approach is used.
