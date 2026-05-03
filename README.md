# SRS Digital Shop 🛍️

A massive, professional-grade E-Commerce platform built for scale. Features a rich customer-facing storefront and a fully integrated, secure Admin Dashboard for complete store management.

## 🚀 Features
- **Real-Time Database:** Seamlessly connected to Firebase Firestore for instantaneous UI updates.
- **Secure Authentication:** Bulletproof Firebase Auth integration with secure routing and guarded admin access.
- **Admin Dashboard:** Full CRUD capabilities for products, real-time analytics, order tracking, and stock management.
- **Shopping Cart & Checkout:** Persistent cart state using Zustand and dynamic cart drawers.
- **Modern UI:** Built with React, Tailwind CSS, and Lucide Icons, ensuring a pixel-perfect, responsive experience across all devices.

## 🛠️ Tech Stack
- **Frontend:** React 18 (Vite), TypeScript, Tailwind CSS
- **Backend/BaaS:** Firebase (Auth, Firestore)
- **State Management:** Zustand
- **Routing:** React Router v6
- **Charts:** Recharts

## 📦 Getting Started

### 1. Setup Firebase
1. Create a new project in the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Authentication** (Email/Password).
3. Enable **Firestore Database** (Start in Test Mode).
4. Get your Firebase config and place it in a `.env` file at the root of the project:
   ```env
   VITE_FIREBASE_API_KEY="your-api-key"
   VITE_FIREBASE_AUTH_DOMAIN="your-auth-domain"
   VITE_FIREBASE_DATABASE_URL="your-database-url"
   VITE_FIREBASE_PROJECT_ID="your-project-id"
   VITE_FIREBASE_STORAGE_BUCKET="your-storage-bucket"
   VITE_FIREBASE_MESSAGING_SENDER_ID="your-messaging-sender-id"
   VITE_FIREBASE_APP_ID="your-app-id"
   VITE_FIREBASE_MEASUREMENT_ID="your-measurement-id"
   ```

### 2. Install & Run
```bash
npm install
npm run dev
```

### 3. Super Admin Access
To access the Admin Dashboard, use the "Quick Login as Super Admin" button in the Auth Modal. It will auto-create the necessary secure roles and log you in.

---
*Built for performance, scalability, and an unmatched user experience.*
