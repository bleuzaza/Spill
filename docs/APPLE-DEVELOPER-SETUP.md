# Settle — Créer l'app sur Apple Developer

Guide pas à pas depuis **Windows**, pour TestFlight via GitHub Actions + EAS (comme Panium).

## Ce dont tu as besoin

- Compte **Apple Developer Program** (99 €/an)
- Accès [App Store Connect](https://appstoreconnect.apple.com)
- Repo GitHub **Settle** : `https://github.com/bleuzaza/Spill` *(à renommer en `Settle` sur GitHub)*
- Compte [expo.dev](https://expo.dev) (gratuit pour builds limités)

---

## Étape 1 — Bundle ID

1. [Identifiers](https://developer.apple.com/account/resources/identifiers/list) → **+**
2. **App IDs** → **App**
3. Description : `Settle`
4. Bundle ID : **Explicit** → `com.cashthetrain.settle`
5. Capabilities recommandées :
   - Aucune case obligatoire dans le portail (le plugin Expo ajoute micro + speech dans le build)
6. **Register**

---

## Étape 2 — App Store Connect

1. [Apps](https://appstoreconnect.apple.com/apps) → **+** → **New App**
2. Plateforme : **iOS**
3. Name : `Settle`
4. Language : French
5. Bundle ID : `com.cashthetrain.settle`
6. SKU : `settle-ios`
7. **Create**

---

## Étape 3 — Clé API (CI)

1. **Users and Access** → **Integrations** → **App Store Connect API**
2. **+** → nom : `Settle CI` (ou réutiliser la clé Panium)
3. Accès : **App Manager** minimum
4. Télécharger le `.p8` (une seule fois)
5. Noter **Key ID** et **Issuer ID**

---

## Étape 4 — Secrets GitHub

Repo **bleuzaza/Spill** → **Settings** → **Secrets and variables** → **Actions**

| Secret | Valeur |
|--------|--------|
| `EXPO_TOKEN` | Token expo.dev (projet Settle) |
| `ASC_KEY_ID` | Key ID |
| `ASC_ISSUER_ID` | Issuer ID |
| `ASC_PRIVATE_KEY` | Contenu complet du `.p8` |

---

## Étape 5 — Initialiser EAS sur ton PC

```powershell
cd D:\APPSTORE\Spill
npm install
npx eas login
npm run eas:init
git add app.json
git commit -m "Configure EAS project ID"
git push
```

---

## Étape 6 — Premier build TestFlight

1. GitHub → **Actions** → **Settle TestFlight** → **Run workflow**
2. Si EAS demande les credentials Apple au premier build, suis les instructions dans les logs ou lance `npx eas credentials -p ios` en local
3. App Store Connect → **TestFlight** → attendre **Ready to test**

---

## Politique de confidentialité

Héberger `docs/privacy-policy.html` (GitHub Pages ou URL publique) et renseigner l'URL dans App Store Connect.
