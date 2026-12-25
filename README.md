# First : site de commande

Site de commande de la pâtisserie First (Oran). Les produits, les prix et les photos sont dans **Supabase**. Le code est sur **GitHub** et publié par **Netlify**.

## Les fichiers

- `index.html` : le site que voient vos clientes
- `admin.html` : votre page pour ajouter des produits (photo, description, formats et prix en DA)
- `config.js` : l'adresse Supabase, la clé publique et votre numéro WhatsApp
- `supabase.sql` : à exécuter une seule fois pour créer la base de données
- `netlify.toml` : réglages de Netlify (rien à modifier)

## Étape 1 : créer la base de données (Supabase)

1. Allez sur supabase.com, créez un compte puis **New project** (choisissez une région en Europe, notez bien le mot de passe de la base).
2. Attendez que le projet soit prêt.
3. Ouvrez `supabase.sql` avec le Bloc-notes et remplacez **TON_EMAIL_ICI** par l'email de votre compte admin (une seule fois dans le fichier). Gardez les guillemets simples.
4. Dans Supabase, ouvrez **SQL Editor**, collez tout le fichier, puis cliquez sur **Run**. Vous devez voir « Success ».
5. Ouvrez **Authentication > Users** puis **Add user** : saisissez le même email et un mot de passe solide, et cochez la confirmation automatique de l'email.
6. Toujours dans Authentication, désactivez les inscriptions ouvertes (« Allow new users to sign up »), pour que personne d'autre ne puisse créer de compte.

## Étape 2 : relier le site à Supabase

1. Dans Supabase, ouvrez **Project Settings > API** (ou « API Keys »).
2. Copiez l'**adresse du projet** (Project URL) et la clé **anon** ou **publishable**. Cette clé est faite pour être publique. N'utilisez **jamais** la clé `service_role`.
3. Ouvrez `config.js` et remplissez :
   - `SUPABASE_URL` : l'adresse du projet
   - `SUPABASE_ANON_KEY` : la clé publique
   - `NUMERO` : votre numéro WhatsApp au format 213XXXXXXXXX

## Étape 3 : mettre le code sur GitHub

1. Sur github.com, créez un dépôt : **New repository** (par exemple `first`).
2. Cliquez sur **uploading an existing file** (ou **Add file > Upload files**) et glissez les 5 fichiers de ce dossier : `index.html`, `admin.html`, `config.js`, `supabase.sql`, `netlify.toml`.
3. Cliquez sur **Commit changes**.

## Étape 4 : relier GitHub à Netlify

1. Sur app.netlify.com, cliquez sur **Add new site > Import an existing project**, puis **GitHub**.
2. Choisissez votre dépôt `first`.
3. Laissez la commande de build **vide** et mettez le répertoire de publication sur `.` (un point), puis cliquez sur **Deploy**.
4. Votre site est en ligne. Chaque fois que vous modifiez un fichier sur GitHub, Netlify le met à jour automatiquement.

## Utiliser la page de gestion

1. Ouvrez `votre-site.netlify.app/admin.html`.
2. Connectez-vous avec l'email et le mot de passe créés à l'étape 1.
3. Cliquez sur **Ajouter un produit** : nom, description, photo, puis un ou plusieurs formats avec leur prix en DA.
4. Enregistrez : le produit apparaît tout de suite sur le site. Vous pouvez aussi masquer, modifier ou supprimer un produit.

## En cas de problème

- **« La carte ne se charge pas »** : vérifiez `config.js` (adresse et clé) et que `supabase.sql` a bien été exécuté.
- **« Le site n'est pas encore relié à la base de données »** : `config.js` est vide.
- **Connexion impossible** : l'utilisateur n'existe pas dans Authentication > Users, ou l'email ne correspond pas à celui écrit dans `supabase.sql`.
- **L'enregistrement échoue** : l'email du compte connecté doit être exactement celui de `supabase.sql`.
- Les polices Veiran et Walkway Rounded s'affichent seulement sur les appareils qui les ont. Pour les afficher partout, ajoutez leurs fichiers au dépôt (si leur licence le permet).

## Sécurité

- La clé publique dans `config.js` est faite pour être visible : ce sont les règles de `supabase.sql` qui protègent vos données.
- Seul l'email indiqué dans `supabase.sql` peut modifier les produits et les photos.
- Ne publiez jamais la clé `service_role` ni le mot de passe de la base.
