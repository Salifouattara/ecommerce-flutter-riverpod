# Noma Shop

Application Flutter e-commerce construite avec Flutter, Riverpod 2.x et une architecture en couches. Le projet propose un catalogue mocke, une recherche, un filtre par categorie, un tri, un panier, des favoris persistants et un profil utilisateur.

## Architecture

```text
lib/
  models/
    cart_item.dart
    product.dart
    user.dart
  repositories/
    product_repository.dart
  providers/
    app_providers.dart
  screens/
    catalog_screen.dart
    product_detail_screen.dart
    cart_screen.dart
    favorites_screen.dart
    profile_screen.dart
    home_shell.dart
  main.dart
```

- `models/` contient les objets immuables du domaine.
- `repositories/` simule la source de donnees et isole l'acces aux produits.
- `providers/` contient l'injection, les chargements asynchrones et la logique metier.
- `screens/` compose l'interface a partir de l'etat Riverpod.

## Providers Riverpod

- `productRepositoryProvider`: injecte `ProductRepository`.
- `productsProvider`: charge la liste avec `AsyncValue<List<Product>>`.
- `productDetailProvider`: charge un produit par identifiant avec gestion loading/error/data.
- `searchQueryProvider`: expose la recherche textuelle.
- `categoryFilterProvider`: expose le filtre de categorie.
- `sortProvider`: expose le tri `Featured`, `Top rated`, `Price: low` ou `Price: high`.
- `filteredProductsProvider`: derive la liste filtree et triee.
- `cartNotifierProvider`: ajoute, supprime, modifie les quantites et expose le panier.
- `cartTotalProvider`: calcule le montant total.
- `favoritesProvider`: gere les favoris et les persiste avec `shared_preferences`.
- `currentUserProvider`: fournit le profil mocke.

## Fonctionnalites

- Catalogue responsive avec recherche et chargement asynchrone.
- Dropdown de filtrage par categorie.
- Menu de tri par prix et notes.
- Navigation vers le detail d'un produit.
- Ajout au panier et aux favoris depuis le detail.
- Panier avec increment, decrement, suppression et total.
- Favoris conserves lors du redemarrage de l'application.
- Profil avec nom, email, avatar et deconnexion fictive.
- Etats d'erreur avec bouton de reessai dans le catalogue et le detail.

## Lancer le projet

Depuis le dossier contenant `pubspec.yaml`:

```bash
flutter pub get
flutter run
```

Pour choisir une cible:

```bash
flutter devices
flutter run -d chrome
```

## Tests et analyse

```bash
flutter analyze
flutter test
```

Les tests couvrent la logique du `CartNotifier`, le rendu du catalogue, la recherche et le filtre par categorie. Les donnees du repository sont mockees, ce qui rend les tests deterministes et independants d'une API distante.
