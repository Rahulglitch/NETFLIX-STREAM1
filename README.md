# Netflix-Style Movie App

A production-ready frontend application with React, Vite, Tailwind CSS, and OMDb API integration. Includes authentication (frontend-only), movie search with debounce, and a Netflix-inspired dark UI.

## Project structure

```
src/
├── assets/          # Static assets (images, fonts)
├── components/      # Reusable UI components (Navbar, MovieCard, LoadingSpinner)
├── pages/           # Route-level page components (Login, Signup, Home, MovieDetails)
├── layouts/         # Layout wrappers (MainLayout with navbar, AuthLayout for login/signup)
├── context/         # React Context (AuthContext for auth state)
├── services/        # API and external service logic (OMDb API with axios)
├── hooks/           # Custom hooks (useDebounce)
├── routes/          # Router config and ProtectedRoute
├── utils/           # Helpers (validation)
├── App.jsx
└── main.jsx
```

**Why each folder exists:**

- **assets** – Static files (logos, images) kept in one place for easy reference and bundling.
- **components** – Reusable pieces used across pages; keeps UI consistent and DRY.
- **pages** – One component per screen/route; clear mapping between URL and view.
- **layouts** – Shared shell (e.g. navbar + outlet) so we don’t repeat structure in every page.
- **context** – Global state (e.g. auth) without prop drilling; single source of truth.
- **services** – All API and external calls in one layer; easy to mock and change backends.
- **hooks** – Reusable state/effect logic (e.g. debounce) separate from UI.
- **routes** – Central routing config and route guards (e.g. ProtectedRoute) in one place.
- **utils** – Pure helpers (validation, formatters) with no UI or side effects.

## How to run the project

1. **Install dependencies**
   ```bash
   npm install
   ```

2. **Environment variable (API key)**
   - Copy `.env.example` to `.env` in the project root.
   - Add your OMDb API key:
     ```
     VITE_OMDB_API_KEY=your_actual_key
     ```
   - Get a free key at: https://www.omdbapi.com/apikey.aspx  
   - If `.env` is missing or the key is empty, the app falls back to the demo key in code (for development only).

3. **Start dev server**
   ```bash
   npm run dev
   ```
   Open the URL shown (e.g. `http://localhost:5173`).

4. **Build for production**
   ```bash
   npm run build
   ```
   Output is in `dist/`. Preview with:
   ```bash
   npm run preview
   ```

## Environment variable setup

- **File:** Create a `.env` file in the **project root** (same level as `package.json`).
- **Security:** Only variables prefixed with `VITE_` are exposed to the browser. Never put secrets that must stay server-only in `VITE_*`; the API key here is client-side by design for this frontend-only app.
- **Sample `.env`:**
  ```env
  VITE_OMDB_API_KEY=3645fe26
  ```
  Replace with your own key in production and add `.env` to `.gitignore` (Vite ignores it by default in some setups; ensure it’s listed).

## Features

- **Auth:** Login and Signup with email/password validation (min 8 chars), localStorage persistence, AuthContext, ProtectedRoute, redirect to home after login.
- **Movies:** Default search “batman”; search bar with debounced input; grid of movie cards (poster, title, year); movie detail page (poster, title, genre, plot, rating, released).
- **UI:** Dark Netflix-style theme, red accents, hover on cards, loading spinner, error states, responsive layout, logout in navbar.

## Tech stack

- React 19 + Vite 7
- Tailwind CSS 4
- React Router DOM 7
- Axios
- Context API (auth)
