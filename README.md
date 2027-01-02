# StreetRide – home trainer dans les vraies rues

Application web pour rouler sur son home trainer **dans les vraies rues**, avec une résistance qui suit la pente du parcours.

**100 % gratuit, sans clé ni carte bancaire** : photos de rue libres, carte OpenStreetMap, itinéraires et altitudes issus de services publics gratuits. Google Street View reste disponible en option pour qui fournit sa propre clé.

## Fonctionnalités

- **Pilotage du home trainer** en Bluetooth FTMS : Decathlon Van Rysel (D100, D500, RCR), Elite (Suito, Direto, Zumo, Tuo, Justo, Avanti…), Wahoo, Tacx… Mode pente simulée avec réglage de difficulté, ou mode ERG. Les modèles « Cycling Power » sans pilotage sont pris en charge en lecture seule.
- **Photos de rue** qui défilent au rythme de la vitesse virtuelle (calculée à partir de la puissance, du poids et de la pente réelle) :
  - photos 360° projetées en perspective et tournées dans le sens du parcours ;
  - fondu enchaîné et léger effet d'avancée entre deux photos ;
  - là où personne n'a encore photographié la route, la carte passe en plein écran.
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
- **intervals.icu** : connexion par clé API personnelle (Settings → Developer Settings). Envoi automatique des sorties (FIT), récupération FTP et poids, et import des séances prévues dans le calendrier intervals.icu pour les rouler en ERG ou en pente.
- **Cols mythiques** : 35 montées de Savoie et Haute-Savoie (Galibier, Madeleine, Iseran, Loze, Granier, Mont du Chat, Colombière, Joux Plane…), à rouler en un clic.
- **Rendu vidéo continu** : chaque photo avance avec vous (zoom calé sur le vrai déplacement) et se fond dans la suivante au fil des mètres, en photos libres comme en Street View.
- **Photo souvenir** : une vraie photo du parcours avec les chiffres de la sortie, à ajouter à l’activité Strava (l’API Strava ne permet pas d’ajouter des photos automatiquement).
- **Séances intervals.icu** : l’app demande le point de départ, crée une boucle de la bonne durée, et propose de prolonger en sortie libre à la fin.
- **ERG logiciel** : pour les home trainers pilotés seulement par niveau de résistance (Domyos…), l’app ajuste le niveau en continu pour tenir la puissance cible des séances. Activé d’office pour les séances intervals.icu.
- **Cible de puissance en direct et synthèse** : jauge « dans la cible / trop fort / trop faible » pendant chaque bloc, puis en fin de sortie le respect de la séance bloc par bloc et le temps passé dans chaque zone.
- **Vidéos YouTube + GPX** : une bibliothèque de vidéos en vue cycliste (lien YouTube + trace GPX de la même sortie) qui défilent à votre vitesse, avec la résistance calculée d’après le GPX. Partage par fichier. Catalogue de 43 vidéos dans le monde : 33 montées et 10 sorties sur le plat (lacs, fleuves, bords de mer), traces calculées sur la route réelle.
- **Installable** sur tablette ou téléphone Android (« Ajouter à l'écran d'accueil »).

**Navigateurs** : Chrome ou Edge sur PC, Mac et Android. Sur iPhone et iPad, Safari et Chrome n'ont pas le Bluetooth web (blocage Apple) : utiliser l'app gratuite **Bluefy – Web BLE Browser** (App Store), qui l'ajoute.

---

## Mise en ligne (à faire une seule fois par le propriétaire du site)

### 1. Publier le site (GitHub Pages)

L'hébergement gratuit GitHub Pages exige un dépôt **public** (le code ne contient aucun secret).

1. **Settings → General → Danger Zone → Change visibility → Public**
2. **Settings → Pages → Build and deployment** : Source = *Deploy from a branch*, Branch = `main`, dossier `/ (root)` → **Save**
3. Après une ou deux minutes, le site est en ligne : `https://<votre-compte>.github.io/<nom-du-dépôt>/`

### 2. Images, cartes et itinéraires : rien à faire

Par défaut, l'app n'utilise que des services gratuits, sans inscription :

| Besoin | Service | Remarque |
|---|---|---|
| Photos de rue | [Panoramax](https://panoramax.fr) (licences libres, dont l'IGN et OpenStreetMap France) | Couverture variable : bonne en ville et sur les grands axes, plus clairsemée en montagne. Chacun peut l'enrichir en filmant ses sorties (caméra 360° ou smartphone). |
| Carte | OpenStreetMap | |
| Itinéraires vélo | [BRouter](https://brouter.de) (profil route), secours OSRM | |
| Altitudes | IGN Géoplateforme (RGE ALTI, très précis en France), secours Open-Meteo | |
| Recherche de lieux | Nominatim (OpenStreetMap), secours Base Adresse Nationale | |

**Facultatif :**
- **Mapillary**, pour ajouter des photos. Créez une application sur [mapillary.com/dashboard/developers](https://www.mapillary.com/dashboard/developers) et copiez le *Client Token* (`MLY|…`). Collez-le dans `config.js` (`mapillaryToken`) ou dans les Réglages de l'app.
- **Google Street View**, pour plus d'images. La clé ne sert qu'aux images et à la carte : itinéraires et altitudes restent gratuits. Une seule API est nécessaire, **Maps JavaScript API**. Google demande une carte bancaire et facture au-delà d'un quota mensuel gratuit.
  - Chaque utilisateur peut coller sa propre clé dans Réglages, rubrique « Option avancée ».
  - Si vous mettez une clé dans `config.js`, restreignez-la à votre domaine et fixez un budget.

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

Téléchargez le dépôt, puis lancez `lancer-streetride-windows.bat` ou `lancer-streetride-mac.command` (Python requis). L'app s'ouvre sur `http://localhost:8765`. Sans configuration, elle fonctionne en mode local : comptes sur l'appareil, défis par fichier. Les photos, la carte et les itinéraires marchent dès le départ.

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
| `config.js` | Configuration publique du site (Supabase, Strava Client ID, jeton Mapillary facultatif) |
| `vendor/` | Bibliothèques Leaflet (carte) et supabase-js, hébergées avec le site |
| `supabase/schema.sql` | Tables et règles de sécurité de la base |
| `supabase/functions/strava-token/` | Échange sécurisé des jetons Strava |
| `manifest.webmanifest`, `sw.js`, `icons/` | Installation sur Android (PWA) |
