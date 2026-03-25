# Improved Places App

O aplicație dezvoltată în Flutter care le permite utilizatorilor să salveze, să gestioneze și să exploreze locațiile lor preferate.

## Funcționalități principale

- **Autentificare**: Sistem simplist de logare și înregistrare folosind email și parolă.
- **Gestionarea Locațiilor**: Utilizatorii pot stoca locuri noi, le pot vizualiza detaliile și le pot șterge (folosind o interfață cu *swipe-to-delete* și dialog de confirmare).
- **Favorite**: Posibilitatea de a marca anumite locuri ca fiind favorite și de a le accesa rapid dintr-un ecran dedicat.
- **Hărți**: Integrare cu hărți pentru a localiza cu precizie locurile salvate.

## Tehnologii și API-uri folosite

- **Flutter & Dart** - Pentru dezvoltarea interfeței și logicii aplicației.
- **Firebase** - Folosit pentru backend (Autentificare prin email/parolă, Bază de date / Stocare de imagini).
- **Google Maps API** - Pentru afișarea hărților și preluarea coordonatelor (folosind o cheie API securizată cu un fișier `.env`).
- **Riverpod** - Pentru managementul eficient al stării aplicației (ex: listele de locuri și favorite).
- **Pachete adiționale**: `flutter_slidable` (pentru meniul de ștergere), `flutter_svg` (pentru iconițe personalizate).

## Configurare proiect

Pentru a rula acest proiect local:
1. Creați un fișier `.env` în rădăcina proiectului și adăugați cheia API pentru hărți: `GOOGLE_MAPS_API_KEY=cheia_ta_aici`
2. Rulați comanda `flutter pub get` pentru a descărca pachetele necesare.
3. Rulați aplicația folosind `flutter run`.
