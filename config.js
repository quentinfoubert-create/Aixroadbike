// =====================================================================
//  Configuration du site StreetRide (fichier public : n'y mettez AUCUN secret)
//  Voir README.md, section « Mise en ligne », pour obtenir ces valeurs.
// =====================================================================
window.SR_CONFIG = {
  appName: 'StreetRide',

  // Supabase (comptes, défis, classements). Laisser vide = mode local uniquement.
  // Supabase > Project Settings > API : « Project URL » et clé « anon / publishable ».
  // La clé anon est faite pour être publique : la sécurité est assurée par les règles de supabase/schema.sql.
  supabaseUrl: '',
  supabaseAnonKey: '',

  // Clé Google Maps du site (facultatif). OBLIGATOIREMENT restreinte au domaine du site
  // (Google Cloud > Identifiants > Restrictions d'application > Sites web).
  // Laisser vide = chaque utilisateur saisit sa propre clé dans Réglages.
  googleMapsKey: '',

  // Client ID de l'application Strava (public). Le Client Secret va UNIQUEMENT
  // dans les secrets de la fonction Supabase « strava-token », jamais ici.
  stravaClientId: ''
};
