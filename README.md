# Chainpress (تشين برس)

Daily word-chain and tile-logic puzzle game in **English & Arabic**, installable as a desktop/mobile **PWA** on Windows, macOS, Android, and iOS.

## Publish to GitHub & Host as a Website (GitHub Pages)

1. In Google AI Studio, click **Save to GitHub** in the top bar to push this project to your GitHub repository.
2. Open your repository on GitHub and go to **Settings → Pages**.
3. Under **Build and deployment → Source**, select **GitHub Actions**.
4. The included workflow builds and publishes the live website automatically to `https://<your-username>.github.io/<repo-name>/`.
5. *(Optional for Google Sign-In)*: In Firebase Console → **Authentication → Settings → Authorized domains**, add `<your-username>.github.io` so cloud streak sync works on your GitHub Pages domain. Guest mode and offline play work immediately without any configuration.

## Install as a Windows App (Recommended — No Coding Tools Needed)

Open the published website in **Microsoft Edge** or **Google Chrome** on Windows and click **Install App / تثبيت التطبيق** in the header to run Chainpress as a standalone desktop window with offline support.

## Run Downloaded Files Locally on Windows

Double-clicking `index.html` directly will not work because browsers cannot run uncompiled TypeScript/React source files via `file://`.

1. Install **Node.js (LTS)** from [nodejs.org](https://nodejs.org/).
2. Extract the downloaded ZIP folder and double-click **`Start-Chainpress-Windows.bat`** (or run `npm install` then `npm run dev` in the folder).
3. The game will open automatically at `http://localhost:3000`.
