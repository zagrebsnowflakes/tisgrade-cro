# TISGRADE validacija – web aplikacija

Statična web aplikacija pilota TISGRADE (Hrvatske ceste, PDV 11): validacija zatvaranja cesta i prometnih traka u regiji Splita.

- `public/` – aplikacija (index.html, data.json, feeds.json, logotipi)
- `firebase.json` – postavke Firebase Hostinga
- `.github/workflows/firebase-deploy.yml` – svaka promjena na grani `main` objavljuje se na Firebase Hosting

Objava ide bez ključa servisnog računa (Workload Identity Federation), jer organizacijska pravila ne dopuštaju izradu ključeva.
Jednokratno postavljanje: pokrenuti `setup-cloud-shell.sh` u Google Cloud Shellu, zatim u GitHubu (Settings → Secrets and variables → Actions → Variables) upisati tri varijable koje skripta ispiše: `GCP_WIF_PROVIDER`, `GCP_SERVICE_ACCOUNT` i `FIREBASE_PROJECT_ID`.
