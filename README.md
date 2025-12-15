# 🎉 Mingle

Mingle is an iOS social event discovery and hosting app that allows users to create, discover, and manage events based on real-time location, distance filtering, and privacy controls. Built with SwiftUI and native Apple frameworks, Mingle delivers a modern, location-aware social experience.

---

## 📱 Features

### 👤 Guest Features
- Discover nearby public and approved private events
- Search events by title, host, city, or address
- Filter events by maximum distance (miles) using live GPS
- View event details, weather, and location
- RSVP to public events
- Request access to private events

### 🧑‍💼 Host Features
- Create and manage events
- Public or private event visibility
- Approve or deny access requests
- View RSVP counts and guest details
- Share event details
- Delete events

### 📍 Location-Based Filtering
- User location is automatically captured from the device
- Event addresses are converted to coordinates internally
- Events outside the selected distance are hidden in real time
- No manual coordinate or address input required from guests

### 🤖 Built-in AI Assistant
- Mingle includes a built-in AI assistant that allows users to:
  - Ask questions about the app
  - Understand features and navigation
  - Get help with events, RSVPs, and hosting
- The AI assistant is accessible directly within the app

---

## 🎥 Demo Video

Demo Video Link:
https://youtu.be/ysu_XgD7dgo

The demo showcases:
- Event discovery with distance filtering
- Creating and managing events
- Guest vs Host experiences
- Private event access approval
- Built-in AI assistant usage

---

## 🏗 Architecture

Mingle follows a MVVM (Model–View–ViewModel) architecture:

- Views: SwiftUI UI layer
- AppStore: Centralized state management
- Models: Users, Events, RSVPs, Access Requests
- Services:
  - LocationService (CoreLocation)
  - GeocodingService (MapKit)
  - WeatherAPI
  - AI Assistant Service

This architecture provides:
- Clear separation of concerns
- Reactive UI updates
- Scalable and maintainable code

---

## 🧩 Technologies Used

- SwiftUI
- Combine
- CoreLocation
- MapKit
- Async/Await
- UserDefaults (local persistence)
- MVVM Architecture
- iOS 17+

---

## 🔐 Privacy & Permissions

Mingle respects user privacy:
- Location access is used only to filter nearby events
- Location is requested when needed
- No manual GPS or address input is required from guests

Required permission:
NSLocationWhenInUseUsageDescription

---

## 🚀 Future Enhancements

- Cloud synchronization (CloudKit / Firebase)
- Push notifications for RSVPs and approvals
- Interactive map-based event browsing
- AI assistant personalization
- Host analytics and admin tools

---

## 🧪 Testing & Previews

- Default coordinates are used for SwiftUI previews and testing
- Real GPS data automatically overrides defaults on device
- Supports Simulator and physical device testing

---

## 👥 Contributors

- Roszhan Raj
- Sunny Palaco
- Tanmay Chaudhari
- Vanessa Iwaki-Honore

---

## 📄 License

This project is intended for educational and demonstration purposes.
