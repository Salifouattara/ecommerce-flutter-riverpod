import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Noma Shop'**
  String get appTitle;

  /// No description provided for @shop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @bag.
  ///
  /// In en, this message translates to:
  /// **'Bag'**
  String get bag;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @greeting.
  ///
  /// In en, this message translates to:
  /// **'Good morning, Maya'**
  String get greeting;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover your next favorite'**
  String get discover;

  /// No description provided for @searchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search products'**
  String get searchProducts;

  /// No description provided for @freshFinds.
  ///
  /// In en, this message translates to:
  /// **'Fresh finds'**
  String get freshFinds;

  /// No description provided for @filterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by category'**
  String get filterByCategory;

  /// No description provided for @noProducts.
  ///
  /// In en, this message translates to:
  /// **'No products match your search.'**
  String get noProducts;

  /// No description provided for @addToBag.
  ///
  /// In en, this message translates to:
  /// **'Add to bag'**
  String get addToBag;

  /// No description provided for @addedToBag.
  ///
  /// In en, this message translates to:
  /// **'Added to your bag'**
  String get addedToBag;

  /// No description provided for @favoriteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add {product} to favorites'**
  String favoriteAdd(String product);

  /// No description provided for @favoriteRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {product} from favorites'**
  String favoriteRemove(String product);

  /// No description provided for @productImage.
  ///
  /// In en, this message translates to:
  /// **'Image of {product}'**
  String productImage(String product);

  /// No description provided for @yourBag.
  ///
  /// In en, this message translates to:
  /// **'Your bag'**
  String get yourBag;

  /// No description provided for @bagSummary.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items ready to go} =1{1 item ready to go} other{{count} items ready to go}}'**
  String bagSummary(int count);

  /// No description provided for @emptyBag.
  ///
  /// In en, this message translates to:
  /// **'Your bag is waiting for something special.'**
  String get emptyBag;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Continue to checkout'**
  String get checkout;

  /// No description provided for @checkoutReady.
  ///
  /// In en, this message translates to:
  /// **'Checkout is ready for your order.'**
  String get checkoutReady;

  /// No description provided for @decreaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity of {product}'**
  String decreaseQuantity(String product);

  /// No description provided for @increaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity of {product}'**
  String increaseQuantity(String product);

  /// No description provided for @removeFromBag.
  ///
  /// In en, this message translates to:
  /// **'Remove {product} from bag'**
  String removeFromBag(String product);

  /// No description provided for @savedPieces.
  ///
  /// In en, this message translates to:
  /// **'Saved pieces'**
  String get savedPieces;

  /// No description provided for @savedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your personal edit, all in one place.'**
  String get savedSubtitle;

  /// No description provided for @emptyFavorites.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a product to save it here.'**
  String get emptyFavorites;

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get yourProfile;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order history'**
  String get orderHistory;

  /// No description provided for @deliveryAddresses.
  ///
  /// In en, this message translates to:
  /// **'Delivery addresses'**
  String get deliveryAddresses;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signedOut.
  ///
  /// In en, this message translates to:
  /// **'You have been safely signed out.'**
  String get signedOut;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @catalogError.
  ///
  /// In en, this message translates to:
  /// **'We could not load the catalog.'**
  String get catalogError;

  /// No description provided for @productError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this product.'**
  String get productError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
