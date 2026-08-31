// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Noma Shop';

  @override
  String get shop => 'Shop';

  @override
  String get saved => 'Saved';

  @override
  String get bag => 'Bag';

  @override
  String get profile => 'Profile';

  @override
  String get greeting => 'Good morning, Maya';

  @override
  String get discover => 'Discover your next favorite';

  @override
  String get searchProducts => 'Search products';

  @override
  String get freshFinds => 'Fresh finds';

  @override
  String get filterByCategory => 'Filter by category';

  @override
  String get noProducts => 'No products match your search.';

  @override
  String get addToBag => 'Add to bag';

  @override
  String get addedToBag => 'Added to your bag';

  @override
  String favoriteAdd(String product) {
    return 'Add $product to favorites';
  }

  @override
  String favoriteRemove(String product) {
    return 'Remove $product from favorites';
  }

  @override
  String productImage(String product) {
    return 'Image of $product';
  }

  @override
  String get yourBag => 'Your bag';

  @override
  String bagSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items ready to go',
      one: '1 item ready to go',
      zero: 'No items ready to go',
    );
    return '$_temp0';
  }

  @override
  String get emptyBag => 'Your bag is waiting for something special.';

  @override
  String get total => 'Total';

  @override
  String get checkout => 'Continue to checkout';

  @override
  String get checkoutReady => 'Checkout is ready for your order.';

  @override
  String decreaseQuantity(String product) {
    return 'Decrease quantity of $product';
  }

  @override
  String increaseQuantity(String product) {
    return 'Increase quantity of $product';
  }

  @override
  String removeFromBag(String product) {
    return 'Remove $product from bag';
  }

  @override
  String get savedPieces => 'Saved pieces';

  @override
  String get savedSubtitle => 'Your personal edit, all in one place.';

  @override
  String get emptyFavorites => 'Tap the heart on a product to save it here.';

  @override
  String get yourProfile => 'Your profile';

  @override
  String get orderHistory => 'Order history';

  @override
  String get deliveryAddresses => 'Delivery addresses';

  @override
  String get notifications => 'Notifications';

  @override
  String get signOut => 'Sign out';

  @override
  String get signedOut => 'You have been safely signed out.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get catalogError => 'We could not load the catalog.';

  @override
  String get productError => 'Unable to load this product.';
}
