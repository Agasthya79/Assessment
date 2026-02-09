# Flutter Assignment - Accordion Collection App

This is a Flutter application developed as part of the assignment. It displays a scrollable list of product collections with an accordion-style UI, featuring smooth expansion animations and a dynamic image gallery.

## 📱 Features

* [cite_start]**Accordion UI:** Expandable and collapsible collection cards[cite: 26].
* [cite_start]**Exclusive Expansion:** Only one collection stays expanded at a time to keep the UI clean[cite: 33].
* **Dynamic Image Gallery:** Displays a horizontal row of images.
* [cite_start]**Smart Overlay:** Automatically adds a clickable `+N` overlay if a collection has more than 4 images[cite: 25].
* [cite_start]**Smooth Animations:** Uses `AnimatedCrossFade` for seamless transitions between states[cite: 34].
* **Optimized Performance:** Uses local assets for instant loading and 60fps scrolling performance.

## 🛠 Approach & Architecture

[cite_start]The project follows a clean architecture principles to ensure maintainability and scalability[cite: 53].

### Project Structure
```text
lib/
├── models/
│   └── product_collection_model.dart  # Data model for collections
├── screens/
│   ├── collection_list_screen.dart    # Main screen with the accordion list
│   └── collection_detail_screen.dart  # Gallery view for specific collections
├── widgets/
│   └── collection_card.dart           # Reusable card widget with expansion logic
└── main.dart                          # App entry point