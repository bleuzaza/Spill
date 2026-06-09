# Settle — Déploiement TestFlight (EAS + GitHub Actions)

Même modèle que **Panium** : pas de Mac requis. Settle utilise **EAS Build** (Expo) au lieu de XcodeGen.

## Prérequis Apple

1. [App Store Connect](https://appstoreconnect.apple.com) — créer l'app **Settle**
2. [Developer](https://developer.apple.com/account/resources/identifiers/list) — App ID **`com.cashthetrain.settle`**
   - Capabilities : **Speech Recognition** + **Microphone** (configurées via le plugin `expo-speech-recognition`)
3. Clé API ASC : **Users and Access → Integrations → App Store Connect API**

Guide complet : [APPLE-DEVELOPER-SETUP.md](APPLE-DEVELOPER-SETUP.md)

## Compte Expo (obligatoire pour EAS)

1. Créer un compte sur [expo.dev](https://expo.dev)
2. Sur ton PC :
   ```powershell
   cd D:\APPSTORE\Spill
   npm install
   npx eas login
   npm run eas:init
   ```
3. `eas:init` remplace `REPLACE_AFTER_EAS_INIT` dans `app.json` par un vrai `projectId`
4. Commit + push le `app.json` mis à jour

## Secrets GitHub (repo Settle)

| Secret | Description |
|--------|-------------|
| `EXPO_TOKEN` | Token [expo.dev/settings/access-tokens](https://expo.dev/settings/access-tokens) |
| `ASC_KEY_ID` | ID clé API App Store Connect |
| `ASC_ISSUER_ID` | Issuer ID |
| `ASC_PRIVATE_KEY` | Contenu du fichier `.p8` |

> Les secrets `ASC_*` peuvent être **les mêmes** que pour Panium.  
> `EXPO_TOKEN` est **spécifique** à Settle (compte Expo).

### Lier le compte Apple à EAS (première fois)

Lors du **premier** build EAS iOS, Expo demande les credentials Apple :

```powershell
npx eas credentials -p ios
```

Ou laisse le premier `eas build` te guider. Tu peux réutiliser le même **Team ID** `4N92TKQ397` que Panium.

## Envoyer une build TestFlight

1. **Actions** → **Settle TestFlight** → **Run workflow**
2. Laisser **Soumettre à TestFlight** coché
3. Attendre ~20–40 min (build cloud EAS + upload)
4. App Store Connect → **TestFlight** → build **Processing** → **Ready to test**

## Développement local

| Commande | Usage |
|----------|--------|
| `npm start` | Expo Go (UI seulement, pas de dictée) |
| `npm run build:ios` | Build EAS manuel depuis Windows |
| `npm run submit:ios` | Soumettre la dernière build à TestFlight |

## Dépannage

| Problème | Action |
|----------|--------|
| `EXPO_TOKEN` manquant | Créer un token sur expo.dev |
| `projectId` invalide | Relancer `npm run eas:init` |
| Dictée ne marche pas | Normal dans Expo Go — utiliser build TestFlight |
| Build number déjà utilisé | EAS `autoIncrement` — relancer le workflow |
| Credentials Apple | `npx eas credentials -p ios` |
