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

  // Jeton client Mapillary « MLY|… » (facultatif) : ajoute des photos de rue à celles de Panoramax.
  mapillaryToken: '',

  // Clé Google Maps (facultatif, PAYANT au-delà du quota gratuit). Laisser vide = mode 100 % gratuit
  // (Panoramax + OpenStreetMap). Si vous en mettez une : restreinte au domaine du site + budget Google.
  googleMapsKey: '',

  // Client ID de l'application Strava (public). Le Client Secret va UNIQUEMENT
  // dans les secrets de la fonction Supabase « strava-token », jamais ici.
  stravaClientId: ''
};
