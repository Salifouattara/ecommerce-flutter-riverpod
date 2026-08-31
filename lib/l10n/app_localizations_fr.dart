// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Boutique Noma';

  @override
  String get shop => 'Boutique';

  @override
  String get saved => 'Favoris';

  @override
  String get bag => 'Panier';

  @override
  String get profile => 'Profil';

  @override
  String get greeting => 'Bonjour, Maya';

  @override
  String get discover => 'Découvrez votre prochain coup de cœur';

  @override
  String get searchProducts => 'Rechercher des produits';

  @override
  String get freshFinds => 'Nouveautés';

  @override
  String get filterByCategory => 'Filtrer par catégorie';

  @override
  String get noProducts => 'Aucun produit ne correspond à votre recherche.';

  @override
  String get addToBag => 'Ajouter au panier';

  @override
  String get addedToBag => 'Ajouté au panier';

  @override
  String favoriteAdd(String product) {
    return 'Ajouter $product aux favoris';
  }

  @override
  String favoriteRemove(String product) {
    return 'Retirer $product des favoris';
  }

  @override
  String productImage(String product) {
    return 'Image de $product';
  }

  @override
  String get yourBag => 'Votre panier';

  @override
  String bagSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles prêts',
      one: '1 article prêt',
      zero: 'Aucun article prêt',
    );
    return '$_temp0';
  }

  @override
  String get emptyBag => 'Votre panier attend quelque chose de spécial.';

  @override
  String get total => 'Total';

  @override
  String get checkout => 'Passer au paiement';

  @override
  String get checkoutReady => 'Votre commande est prête à être validée.';

  @override
  String decreaseQuantity(String product) {
    return 'Diminuer la quantité de $product';
  }

  @override
  String increaseQuantity(String product) {
    return 'Augmenter la quantité de $product';
  }

  @override
  String removeFromBag(String product) {
    return 'Retirer $product du panier';
  }

  @override
  String get savedPieces => 'Articles favoris';

  @override
  String get savedSubtitle => 'Votre sélection personnelle, réunie ici.';

  @override
  String get emptyFavorites =>
      'Touchez le cœur d’un produit pour l’enregistrer ici.';

  @override
  String get yourProfile => 'Votre profil';

  @override
  String get orderHistory => 'Historique des commandes';

  @override
  String get deliveryAddresses => 'Adresses de livraison';

  @override
  String get notifications => 'Notifications';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signedOut => 'Vous avez été déconnecté en toute sécurité.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get catalogError => 'Impossible de charger le catalogue.';

  @override
  String get productError => 'Impossible de charger ce produit.';
}
