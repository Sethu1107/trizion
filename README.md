# Car Rental App

A Flutter application for browsing and booking premium cars.

##  Features

- **Login**: Secure login with password visibility toggle.
  - **Default Credentials**:
    - Email: `test@test.com`
    - Password: `12345678`
- **Dashboard (My Garage)**:
  - View a curated list of premium cars (Mercedes, Audi, Porsche, Tesla, etc.).
  - Detailed car cards with images, pricing, and basic specs.
- **Car Details**:
  - Immersive car detail view with large images.
  - Specifications breakdown (Seats, Transmission, Fuel).
  - "Book Now" CTA.
- **Booking Flow**:
  - Select date range with a custom-themed picker.
  - Automated cost calculation.
  - Booking confirmation screen with order summary.

##  Tech Stack

- **Flutter**: UI Toolkit.
- **Riverpod**: State Management.
- **GoRouter**: Navigation.
- **Fluttertoast**: User feedback (toasts).

##  Getting Started

1.  **Prerequisites**: Ensure you have Flutter installed and set up.
2.  **Clone the Repo**:
    ```bash
    git clone <repository_url>
    cd trizion_task
    ```
3.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Run the App**:
    ```bash
    flutter run
    ```

##  Design

- **Theme**: Premium Light Theme.
- **Colors**:
  - Background: Soft Light Grey (`#F3F4F6`)
  - Primary: Classic Blue (`#1E88E5`)
  - Surface: White (`#FFFFFF`)
- **Typography**: Clean and consistent font hierarchy using `PrimaryText`.

##  Project Structure

- `lib/core`: Constants, Router, Network config.
- `lib/features`: Feature-based architecture (Auth, Car, Booking).
- `lib/shared`: Reusable widgets (PrimaryScaffold, PrimaryText).

---
**Note**: Images are fetched from Unsplash. Ensure internet access is enabled on your device/emulator.
# trizion
