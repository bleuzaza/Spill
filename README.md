# Settle

App iOS/Android (Expo) — décharge mentale : notes, agenda, dictée vocale.

## Stack

- Expo SDK 54 · React Native
- Stockage local (AsyncStorage)
- Dictée : `expo-speech-recognition` (build natif / TestFlight uniquement)
- Déploiement iOS : **EAS Build** + GitHub Actions (sans Mac)

## Structure repo (racine = `Settle/`)

```
Settle/
├── .github/workflows/     # TestFlight CI
├── ci/                      # Scripts de vérification
├── docs/                    # Guides Apple + TestFlight
├── src/                     # Code app
├── assets/
├── coolvetica/              # Police (Typodermic — vérifier licence App Store)
├── eas.json
├── app.json
└── scripts/setup-windows.ps1
```

## Installation Windows (`D:\APPSTORE\Spill`)

```powershell
cd D:\APPSTORE\Spill
.\scripts\setup-windows.ps1
```

Puis :

```powershell
npx eas login
npm run eas:init
git add app.json && git commit -m "Configure EAS project" && git push
```

## TestFlight

Repo : [github.com/bleuzaza/Spill](https://github.com/bleuzaza/Spill) *(renommer en `Settle` sur GitHub quand tu veux)*

Voir [docs/TESTFLIGHT.md](docs/TESTFLIGHT.md) et [docs/APPLE-DEVELOPER-SETUP.md](docs/APPLE-DEVELOPER-SETUP.md).

1. Créer l'app `com.cashthetrain.settle` sur Apple Developer
2. Secrets GitHub : `EXPO_TOKEN`, `ASC_KEY_ID`, `ASC_ISSUER_ID`, `ASC_PRIVATE_KEY`
3. Actions → **Settle TestFlight** → Run workflow

## Développement

| Commande | Description |
|----------|-------------|
| `npm start` | Dev Expo Go (pas de dictée) |
| `npm run build:ios` | Build EAS production |
| `npm run submit:ios` | Soumettre dernière build TestFlight |

## Bundle ID

`com.cashthetrain.settle` — Team `4N92TKQ397`
