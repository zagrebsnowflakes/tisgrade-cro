# TISGRADE validacija – web aplikacija

Statična web aplikacija pilota TISGRADE (Hrvatske ceste, PDV 11): validacija zatvaranja cesta i prometnih traka u regiji Splita.

- `public/` – aplikacija (index.html, data.json, feeds.json, logotipi)
- `firebase.json` – postavke Firebase Hostinga
- `.github/workflows/firebase-deploy.yml` – svaka promjena na grani `main` objavljuje se na Firebase Hosting

Potrebno u postavkama repozitorija (Settings → Secrets and variables → Actions):
- tajna `FIREBASE_SERVICE_ACCOUNT` – JSON ključ servisnog računa Firebase projekta
- varijabla `FIREBASE_PROJECT_ID` – ID Firebase projekta
