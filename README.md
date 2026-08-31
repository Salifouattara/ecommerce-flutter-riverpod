# Noma Shop
[![Flutter CI](https://github.com/Salifouattara/ecommerce-flutter-riverpod/actions/workflows/flutter_test.yml/badge.svg)](https://github.com/Salifouattara/ecommerce-flutter-riverpod/actions/workflows/flutter_test.yml)


## Architecture

```text
lib/
├── l10n/          # Sources ARB et classes générées
├── models/        # Entités métier immuables
├── repositories/  # Accès aux données
├── providers/     # État et logique Riverpod
├── screens/       # Présentation et interactions
└── main.dart      # Composition, thème et localisation
```

Le flux de dépendances suit `screens → providers → repositories/models`. Les notifiers portent les mutations métier et le repository isole la source du catalogue.

## Providers Riverpod

| Provider | Type | Responsabilité |
|---|---|---|
| `productRepositoryProvider` | `Provider` | Injection du repository |
| `productsProvider` | `FutureProvider` | Chargement du catalogue |
| `productDetailProvider` | `FutureProvider.family` | Produit par identifiant |
| `searchQueryProvider` | `StateProvider` | Recherche courante |
| `filterQueryProvider` | alias | Compatibilité filtre texte |
| `categoryFilterProvider` | `StateProvider` | Catégorie active |
| `sortProvider` | `StateProvider` | Tri actif |
| `filteredProductsProvider` | `Provider<AsyncValue>` | Recherche, filtre et tri |
| `cartNotifierProvider` | `NotifierProvider` | Panier et quantités |
| `cartTotalProvider` | `Provider` | Total calculé |
| `favoritesProvider` | `NotifierProvider` | Favoris persistants |
| `currentUserProvider` | `Provider` | Profil courant |

## Installation et lancement

Flutter stable et Dart compatible avec `^3.13.0` sont requis.

```bash
flutter pub get
flutter gen-l10n
flutter run
```

La locale système sélectionne automatiquement l’anglais ou le français.

## Qualité et tests

```bash
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test --coverage
flutter test integration_test
```

La CI exécute formatage, analyse statique et tests avec couverture sur `main`.

## Accessibilité

Les images produit et l’avatar utilisent `Semantics(image: true, label: ...)`. Les favoris et contrôles du panier exposent des `tooltip` localisés, repris dans l’arbre sémantique. Les destinations de navigation possèdent des labels localisés. Tout nouveau contrôle personnalisé doit utiliser `Semantics(button: true, label: ..., child: ...)` et masquer les descriptions visuelles dupliquées via `ExcludeSemantics` ou `excludeFromSemantics`.

## Versionnement

Le projet suit Semantic Versioning. Voir [CHANGELOG.md](CHANGELOG.md).
