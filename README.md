# ☕ Buy a Coffee ⚡

An ultra-premium, high-fidelity specialty coffee ordering application built using Flutter. This app features a gorgeous custom design combining sleek dark modes, premium crema gradients, tactile **3D Neobrutalist components**, and **custom canvas physics-based animations** to deliver an elite, sensory-rich mobile experience.

> [!NOTE]  
> The codebase has been meticulously modularized. A massive 2,600+ line single view was cleanly refactored into isolated feature tabs, reusable custom widgets, and decoupled services under a structured Clean Architecture layout.

---

## 🌟 Visual Showcase & Micro-Animations

### 🌊 1. Fluid Crema Ripple Splash Screen
The application opens with a dynamic canvas-painted espresso cup filling with crema. It uses organic sine wave algorithms moving in counter-phase to simulate actual fluid physics, complete with rising hot steam vectors and staggered scaling animations.

### 🎛️ 2. Tactile Neobrutalist Design
Interactive elements like input fields, social login buttons, and primary action triggers utilize a custom **Neobrutalist 3D-pressing effect**. Tapping elements physically translates them down-right ($+4px, +4px$) and squashes their solid black dropshadow offset to $0$, providing tactile feedback.

### 🎛️ 3. Parallax Swipe Hero Cards
The Onboarding flow drives custom card-swinging and tilting behaviors. An `AnimatedBuilder` listens to a `PageController` scroll offset, calculating dynamic rotation and perspective scaling relative to the user's swipe speed.

### ⚡ 4. Lightning Espresso Brewing Dialog
When initiating a quick order, an interactive dialog simulates a professional gravity-fed espresso pull. It combines a dynamic thermometer fluid gauge, rising hot steam, dripping coffee droplets, and custom canvas-based gravity confetti particles.

### 🎨 5. Bespoke AI Sensory Coffee Sommelier
The Explore category screen is upgraded to a sensory matchmaking sommelier. It couples a custom-painted glass beaker with volumetric fluid that animates (using custom sine-wave physics) and color-interpolates dynamically based on a user's roast preference slider (Light gold crema to deep dark obsidian). Users check favorite flavor pills, matching dynamically against single-origins with weighted percentages (e.g. `98% MATCH`), and can purchase customized creations instantly.

---

## 🛠️ Technology Stack & Libraries

| Category | Tool / Package | Description |
| :--- | :--- | :--- |
| **Core** | **Flutter & Dart SDK** | Cross-platform GPU-accelerated rendering engine |
| **State Management** | **`flutter_bloc` & `bloc`** | Predictable, reactive event-driven state container |
| **Dependency Injection** | **`get_it`** | Lightweight, fast service locator for decoupled registries |
| **Iconography** | **`iconsax_plus`** | Unified premium vector pack (Linear & Bold sets) |
| **Typography** | **`google_fonts`** | Sleek font families (`Plus Jakarta Sans`, `Exo 2`, etc.) |
| **Networking** | **`dio` & `retrofit`** | Type-safe REST client with integrated interceptor logging |
| **Animations** | **Custom Painters & Canvas** | Sine wave fluid equations, gravity drops, scale transitions |

---

## 📂 Architecture & Modular Decomposition

The codebase has been refactored from a monolithic layout into a highly decoupled, modular structure, facilitating clean maintenance and static type-safety:

```mermaid
graph TD
    A[main.dart / app.dart] --> B[Shell: HomeScreen]
    B -->|HomeTab| C[lib/features/home/ui/tabs/home_tab.dart]
    B -->|ExploreTab| D[lib/features/explore/ui/explore_tab.dart]
    B -->|CartTab| E[lib/features/cart/ui/cart_tab.dart]
    B -->|OrdersTab| F[lib/features/orders/ui/orders_tab.dart]
    C -->|Uses| C1[Home Widgets: category_chip.dart, brew_card.dart]
    D -->|Uses| D1[Explore Widgets: category_explorer_card.dart]
    E -->|Uses| E1[Cart Widgets: cart_item_card.dart, checkout_button.dart]
    F -->|Uses| F1[Orders Widgets: active_order_tracker.dart, past_order_card.dart, brewing_dialog.dart, fab_quick_order.dart]
    A --> G[Auth Flow: Login & Signup Screens]
    A --> H[Onboarding Flow: Onboarding Screen]
    I[Core Utils: AppText, AppTextFormField, CommonScreen] -.-> B
```

> [!IMPORTANT]  
> All API network logic is bypassed in favor of local mock databases and reactive local states. State management variables (e.g., active cart items, navigation index) reside in the parent coordinator `HomeScreen` and are cleanly bound to views via type-safe callback events.

---

## 🔑 Login Credentials

The application uses local session storage with predefined credentials for instant testing:
*   **Email**: `abdoreda@gmail.com`
*   **Password**: `123456`

---

## ☕ Custom Fluid Physics Formulation

To construct the liquid wave filling effect in the splash screen and brewing dialog, the application computes wave offsets inside a `CustomPainter` using Dart's trigonometric libraries:

$$\text{y}(\text{x}) = \sin\left(\frac{\text{x}}{\text{width}} \times 2\pi \times f + \text{phase}\right) \times A + \text{heightOffset}$$

Where:
*   $f$ is the wave frequency (cycles across the cup width).
*   $\text{phase}$ is the time-dependent phase shift driven by the `AnimationController`.
*   $A$ is the wave amplitude, representing the depth of the fluid ripples.
*   $\text{heightOffset}$ is the animated fill-level from bottom to top.

---

## 🚀 Installation & Running

### 📋 Prerequisites
- Flutter SDK `^3.11.4` (or latest stable Dart/Flutter toolchains)
- An active Android Emulator, iOS Simulator, or connected Physical Device

### ⚙️ Build Commands

1. **Clone and navigate to the project root**:
   ```bash
   cd buy_me_a_coffee
   ```

2. **Retrieve dependencies**:
   ```bash
   flutter pub get
   ```

3. **Verify compilation static cleanliness**:
   ```bash
   flutter analyze --no-fatal-infos
   ```

4. **Launch the application in Developer mode**:
   ```bash
   flutter run
   ```

---

## 💎 Project File Structure Map

```text
lib/
├── config/
│   └── routes/                 # Core navigation routes & names
├── core/
│   ├── constants/              # App strings, colors, assets
│   ├── helpers/                # Layout spacing helpers
│   └── utils/                  # Reusable typography and Form controllers
├── features/
│   ├── auth/
│   │   ├── logic/              # Auth state cubits
│   │   └── ui/screens/         # Login & Signup screens
│   ├── home/
│   │   ├── ui/
│   │   │   ├── screens/        # HomeScreen Tab Coordinator
│   │   │   ├── tabs/           # Home, Browse, Cart, and Orders views
│   │   │   └── widgets/        # BrewCard, CategoryChip, BrewingDialog, etc.
│   │   └── data/               # Specialty coffee mock lists
│   ├── onboarding/
│   │   └── ui/                 # Parallax pages & Neobrutalist buttons
│   └── splash/
│   │   └── ui/                 # Custom wave-ripple canvas splash
└── main.dart                   # Application entry point
```
