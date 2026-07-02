# Le Revenu — Test Technique Flutter

Ce projet est une proposition de page d'accueil mobile pour l'application **Le Revenu**, développée en Flutter dans le cadre du test technique pour Overlord Technologies.

## 📱 Fonctionnalités
- **Home Page dynamique** avec différentes sections : 
  - Bandeau boursier (défilement continu)
  - Bandeau Flash Info (animations de transitions)
  - Article principal à la Une (Hero card avec image de fond)
  - Rubriques filtrables avec chips interactifs
  - Différents layouts de cartes d'articles (liste standard, compacte, tendances numérotées, carrousel thématique horizontal)
- **Navigation et Routing** :
  - **AppBottomNavBar** redessinée : une barre flottante premium inspirée du design de l'application LoL Esports (fond blanc, capsule de sélection animée et glissante, transitions fluides, retours haptiques). Elle permet de naviguer entre l'Accueil, Bourse, Vidéos, et Profil.
  - Navigation vers l'écran **Détails de l'Article** au tap sur n'importe quelle carte article.
- **Filtres interactifs** : Les rubriques ("Bourse", "Immobilier", etc.) cliquables permettent de filtrer dynamiquement la liste principale des articles (correction de la comparaison d'instances d'objets `Category` via surcharge d'opérateurs).
- **Icône & Splash Screen Natifs (Android)** : Génération d'une icône d'application premium (lettre "R" blanche serif sur fond rouge `#C8102E` de la marque) et d'un écran de démarrage (Splash Screen) natif Android assorti.
- **Support des "Fake Data"** : Modèles de données typés et instanciés de manière statique pour simuler une API, avec des images aléatoires via `picsum.photos`.
---------------------------------------------------------------------------------------------------------------------
### 1. Organisation du projet
- **Architecture Feature-First** : Découpage propre par domaine fonctionnel (`home`, `article`, `main`) avec une séparation stricte entre les pages d'assemblage et les composants graphiques internes (`widgets/`).
- **Gestion des ressources** : Centralisation des styles typographiques (`app_text_styles.dart`), des thèmes graphiques (`app_theme.dart`), des variables de couleurs (`app_colors.dart`) et des chaînes d'assets sous le répertoire `core/`.

### 2. Réutilisabilité des composants
- **Widgets transversaux** : Les composants d'interface tels que `CategoryTag` (pastille + texte), `PremiumBadge`, `SearchBarWidget` (avec tap-outside focus dismissal) et `EmptyState` sont complètement autonomes et réutilisables.
- **Structure modulaire** : Les cartes articles (`ArticleCard`) s'adaptent de façon fluide aux différents contextes de listes et de rubriques de l'application.

### 3. Performances de l'interface
- **Mise en cache** : Utilisation du package `cached_network_image` sur les miniatures et illustrations pour une mise en cache persistante des images distantes.

### 4. Sens du détail & Expérience utilisateur (UX)
- **Barre de navigation premium** : Création d'une capsule de navigation flottante avec un indicateur glissant et des micro-animations de rebond de type "spring" sur les icônes.
- **Retours haptiques tactiles** : Intégration de vibrations physiques discrètes (`HapticFeedback.lightImpact()`) sur les sélections d'onglets pour une sensation premium.
- **Branding soigné** : Configuration d'un Splash Screen natif et d'icônes adaptives Android aux couleurs de la marque (*Le Revenu*).

## 🏗️ Architecture et Organisation du Code

L'architecture suit une approche **"Feature-First"**, séparant proprement les domaines logiques et facilitant la scalabilité du projet :

```
lib/
├── main.dart
├── core/
│   ├── theme/
│   │   ├── app_colors.dart        // Couleurs de la marque (Bleu marine, rouge, or)
│   │   ├── app_text_styles.dart   // Typographie
│   │   └── app_theme.dart         // Configuration ThemeData Material 3
│   └── constants/
│       └── app_constants.dart     // Dimensions, radius, durées d'animation
│       └── assets.dart            // Images et icônes
├── data/
│   ├── fake/
│   │   └── fake_data.dart         // Données statiques
│   └── models/                    // Modèles typés (Article, Category, MarketIndex)
├── features/
│   ├── main/                      // Scaffold principal (Bottom Nav)
│   ├── home/                      // Feature: Page d'accueil
│   │   ├── home_screen.dart       // Assemblage avec CustomScrollView
│   │   └── widgets/               // Composants propres à la Home (MarketTicker avec boucle de défilement infinie fluide)
│   ├── article/                   // Feature: Lecture d'article
│   └── shared/                    // Écrans partagés (ex: Placeholder)
└── shared/
    └── widgets/                   // Composants réutilisables transversalement
```

### Choix Techniques et Bonnes Pratiques
1. **Typographie** : Utilisation du package `google_fonts` avec **Merriweather** (Serif) pour les titres, conférant une autorité "presse financière", et **Inter** (Sans-Serif) pour le corps de texte assurant une lisibilité optimale.
2. **Performances** :
   - Utilisation massive des constructeurs `const` pour optimiser le rendu.
   - Assemblage de la Home via un `CustomScrollView` et des `SliverList` / `SliverToBoxAdapter` pour garantir des 60 FPS fluides même avec beaucoup de contenu.
   - Les images utilisent `cached_network_image` pour la mise en cache persistante et éviter les rechargements réseau inutiles.
3. **Design System & Ticker** : 
   - Création de `AppColors` et `AppTextStyles` pour centraliser les choix de design et éviter les valeurs "en dur" éparpillées dans le code.

## 🚀 Installation & Lancement

1. Clonez ce dépôt.
2. Installez les dépendances :
   ```bash
   flutter pub get
   ```
3. Lancez l'application :
   ```bash
   flutter run
   ```

## 🛠️ Packages utilisés
- `google_fonts`: Typographie web.
- `cached_network_image`: Chargement optimisé des images.
- `intl`: Formatage des valeurs numériques.
- `flutter_launcher_icons`: Génération automatique des icônes d'application sous Android.
- `flutter_native_splash`: Création et configuration de l'écran de démarrage natif.

Merci de votre attention !
