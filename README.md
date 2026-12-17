# StreetRide – home trainer & Google Street View

Application web pour rouler sur son home trainer **dans les vraies rues** (Google Street View), avec une résistance qui suit la pente du parcours.

## Fonctionnalités

- **Pilotage du home trainer** en Bluetooth FTMS : Decathlon Van Rysel (D100, D500, RCR), Elite (Suito, Direto, Zumo, Tuo, Justo, Avanti…), Wahoo, Tacx… Mode pente simulée avec réglage de difficulté, ou mode ERG. Les modèles « Cycling Power » sans pilotage sont pris en charge en lecture seule.
- **Street View** qui défile au rythme de la vitesse virtuelle, calculée à partir de la puissance, du poids et de la pente réelle.
- **Encarts façon Whoosh** : temps, distance, vitesse et vitesse moyenne, puissance (3 s) et puissance moyenne, NP, W/kg, cadence, FC, pente, D+.
- **Annonce des montées**, en bandeau et à la voix : « Dans 1 km : montée de 2,3 km à 6,8 % », sommet, passages raides, descentes.
- **Parcours** :
  - import GPX ;
  - boucle au hasard selon une distance et un D+ (ou un type de relief) ;
  - trajet de A à B, avec détour au hasard si une distance est demandée ;
  - itinéraires Strava.
- **Séances structurées** (10 types) et **plans d'entraînement** progressifs calés sur la FTP.
- **Comptes en ligne**, avec synchronisation entre appareils.
- **Défis contre un fantôme**, partagés par simple lien, et **classements par parcours**.
- **Strava** : envoi automatique de la sortie en « Vélo virtuel ». **Coros / Garmin** : export FIT. Export TCX et GPX.
- **Installable** sur tablette ou téléphone Android (« Ajouter à l'écran d'accueil »).

**Navigateurs** : Chrome ou Edge sur PC, Mac et Android. Sur iPhone et iPad, Apple bloque le Bluetooth dans le navigateur, donc l'app ne peut pas fonctionner.

---

## Mise en ligne (à faire une seule fois par le propriétaire du site)

### 1. Publier le site (GitHub Pages)

L'hébergement gratuit GitHub Pages exige un dépôt **public** (le code ne contient aucun secret).

1. **Settings → General → Danger Zone → Change visibility → Public**
2. **Settings → Pages → Build and deployment** : Source = *Deploy from a branch*, Branch = `main`, dossier `/ (root)` → **Save**
3. Après une ou deux minutes, le site est en ligne : `https://<votre-compte>.github.io/<nom-du-dépôt>/`

### 2. Clé Google Maps

1. Sur [console.cloud.google.com](https://console.cloud.google.com), créez un projet et activez ces API : **Maps JavaScript API**, **Directions API**, **Elevation API**, **Geocoding API**.
2. **Identifiants → Créer une clé API**, puis :
   - **Restrictions d'application** : *Sites web*, avec `https://<votre-compte>.github.io/*`
   - **Restrictions d'API** : les 4 API ci-dessus
3. **Facturation → Budgets et alertes** : créez un budget (par exemple 10 €) avec une alerte à 50 %.
4. Collez la clé dans `config.js` (champ `googleMapsKey`).

Si vous laissez la clé vide, chaque utilisateur devra saisir sa propre clé dans les Réglages.

### 3. Serveur Supabase (comptes, défis, classements)

1. Créez un projet gratuit sur [supabase.com](https://supabase.com), en région Europe (par exemple Paris ou Francfort).
2. **SQL Editor → New query** : collez le contenu de `supabase/schema.sql`, puis **Run**.
3. **Authentication → URL Configuration** : *Site URL* = l'adresse du site (étape 1).
4. **Project Settings → API** : recopiez le *Project URL* et la clé *anon / publishable* dans `config.js` (`supabaseUrl`, `supabaseAnonKey`).
   - La clé anon est faite pour être publique.
   - La sécurité repose sur les règles du schéma : chacun ne modifie que ses propres données, et les réglages privés ne sont lisibles que par leur propriétaire.

### 4. Strava (facultatif)

1. Sur [strava.com/settings/api](https://www.strava.com/settings/api), créez une application. *Authorization Callback Domain* = `<votre-compte>.github.io`
2. Dans Supabase, **Edge Functions → Deploy a new function**, nommée `strava-token`. Collez le code de `supabase/functions/strava-token/index.ts` et déployez.
3. **Edge Functions → Secrets** : ajoutez `STRAVA_CLIENT_ID` et `STRAVA_CLIENT_SECRET`.
4. Dans `config.js`, renseignez `stravaClientId`. Le **Client Secret ne va jamais dans config.js.**
5. ⚠️ Une nouvelle application Strava n'accepte qu'**un seul athlète** (son créateur). Pour l'ouvrir à d'autres, demandez une augmentation de la limite depuis la page de l'application Strava. En attendant, les autres utilisateurs peuvent exporter le FIT et l'importer à la main.

---

## Utilisation locale (sans hébergement)

Téléchargez le dépôt, puis lancez `lancer-streetride-windows.bat` ou `lancer-streetride-mac.command` (Python requis). L'app s'ouvre sur `http://localhost:8765`. Sans configuration, elle fonctionne en mode local : comptes sur l'appareil, défis par fichier.

## Données et confidentialité

- **Sur l'appareil** (navigateur) : réglages, historique, jetons Strava.
- **En ligne** (Supabase, si l'utilisateur crée un compte) :
  - pseudo ;
  - réglages privés (FTP, poids, plan), lisibles par leur seul propriétaire ;
  - pour chaque sortie : statistiques (durée, distance, D+, puissance) et progression temps/distance du « fantôme ».
- **Jamais envoyé en ligne** : la fréquence cardiaque.
- **Publication** : chaque utilisateur peut désactiver la publication de ses sorties dans les classements. La suppression d'une sortie dans l'historique la supprime aussi en ligne.

## Structure

| Fichier | Rôle |
|---|---|
| `index.html` | L'application complète |
| `config.js` | Configuration publique du site (Supabase, clé Google, Strava Client ID) |
| `supabase/schema.sql` | Tables et règles de sécurité de la base |
| `supabase/functions/strava-token/` | Échange sécurisé des jetons Strava |
| `manifest.webmanifest`, `sw.js`, `icons/` | Installation sur Android (PWA) |
