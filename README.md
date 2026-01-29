# Viggy 🍔 – Flutter Food Delivery App Demo

**Viggy** is a modern, responsive **food delivery application** built entirely with Flutter, showcasing real-world features like seamless state management, offline cart persistence, delightful animations, and intuitive UX interactions.

### Key Highlights
- **State Management**: Powered by **Riverpod** (^2.5.1) for clean, scalable reactivity
- **Offline Support**: **Hive** + **Hive Flutter** for fast, local storage of cart/items
- **UI/UX Polish**:
  - **flutter_screenutil** for pixel-perfect responsive design across devices
  - **Lottie** animations for engaging onboarding/splash/feedback
  - **slide_to_act** for satisfying "slide to confirm" order actions
- **Media Handling**: **image_picker** integration for profile/food image uploads
- **Other Goodies**: Cupertino icons, Material design foundation, and asset-organized structure

This project serves as a solid portfolio piece demonstrating production-ready Flutter patterns for on-demand food apps (similar to Swiggy/Zomato clones but lightweight and focused on core UX).

### Tech Stack
- Flutter (Dart ^3.10+)
- Riverpod, Hive, Lottie, ScreenUtil, SlideToAct, AudioPlayers,

### Getting Started
```bash
# Clone & install
git clone https://github.com/davudsagar9-dev/viggy.git
cd viggy
flutter pub get
# Run on device/emulator
flutter run
