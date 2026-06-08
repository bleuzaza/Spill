# Spill — Créer l'app sur Apple Developer

Guide pas à pas depuis **Windows**, pour TestFlight via GitHub Actions + EAS (comme Panium).

## Ce dont tu as besoin

- Compte **Apple Developer Program** (99 €/an)
- Accès [App Store Connect](https://appstoreconnect.apple.com)
- Repo GitHub **Spill** : `https://github.com/bleuzaza/Spill`
- Compte [expo.dev](https://expo.dev) (gratuit pour builds limités)

---

## Étape 1 — Bundle ID

1. [Identifiers](https://developer.apple.com/account/resources/identifiers/list) → **+**
2. **App IDs** → **App**
3. Description : `Spill`
4. Bundle ID : **Explicit** → `com.cashthetrain.spill`
5. Capabilities recommandées :
   - Aucune case obligatoire dans le portail (le plugin Expo ajoute micro + speech dans le build)
6. **Register**

---

## Étape 2 — App Store Connect

1. [Apps](https://appstoreconnect.apple.com/apps) → **+** → **New App**
2. Plateforme : **iOS**
3. Name : `Spill`
4. Language : French
5. Bundle ID : `com.cashthetrain.spill`
6. SKU : `spill-ios`
7. **Create**

---

## Étape 3 — Clé API (CI)

1. **Users and Access** → **Integrations** → **App Store Connect API**
2. Générer une clé (ou réutiliser celle de Panium)
3. Télécharger le `.p8` (une seule fois)
4. Noter **Key ID** et **Issuer ID**

---

## Étape 4 — Secrets GitHub

Repo **bleuzaza/Spill** → **Settings** → **Secrets and variables** → **Actions**

| Secret | Valeur |
|--------|--------|
| `EXPO_TOKEN` | Token expo.dev |
| `ASC_KEY_ID` | Key ID |
| `ASC_ISSUER_ID` | Issuer ID |
| `ASC_PRIVATE_KEY` | Contenu complet du `.p8` |

---

## Étape 5 — Initialiser EAS sur ton PC

```powershell
cd D:\APPSTORE\Spill
.\scripts\setup-windows.ps1
npx eas login
npm run eas:init
git add app.json
git commit -m "Configure EAS project ID"
git push
```

---

## Étape 6 — Première build TestFlight

1. GitHub → **Actions** → **Spill TestFlight** → **Run workflow**
2. Si EAS demande les credentials Apple au premier build, suis les instructions dans les logs ou lance `npx eas credentials -p ios` en local
3. TestFlight sur iPhone → installer → **la dictée vocale fonctionne**

---

## Team ID

Équipe Apple utilisée (même que Panium) : **`4N92TKQ397`**
