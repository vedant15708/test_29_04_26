// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Login`
  String get login {
    return Intl.message('Login', name: 'login', desc: '', args: []);
  }

  /// `Signup`
  String get signup {
    return Intl.message('Signup', name: 'signup', desc: '', args: []);
  }

  /// `hello ! `
  String get hello {
    return Intl.message('hello ! ', name: 'hello', desc: '', args: []);
  }

  /// `Create Account`
  String get createAccount {
    return Intl.message(
      'Create Account',
      name: 'createAccount',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Search Flights`
  String get searchFlights {
    return Intl.message(
      'Search Flights',
      name: 'searchFlights',
      desc: '',
      args: [],
    );
  }

  /// `Boarding Pass`
  String get boardingPass {
    return Intl.message(
      'Boarding Pass',
      name: 'boardingPass',
      desc: '',
      args: [],
    );
  }

  /// `By continuing, you agree to the `
  String get term1 {
    return Intl.message(
      'By continuing, you agree to the ',
      name: 'term1',
      desc: '',
      args: [],
    );
  }

  /// `Terms of Service`
  String get term2 {
    return Intl.message('Terms of Service', name: 'term2', desc: '', args: []);
  }

  /// ` and `
  String get term3 {
    return Intl.message(' and ', name: 'term3', desc: '', args: []);
  }

  /// `Privacy Policy`
  String get PrivacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'PrivacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Let’s Discover\nA New Country !`
  String get discoverCountry {
    return Intl.message(
      'Let’s Discover\nA New Country !',
      name: 'discoverCountry',
      desc: '',
      args: [],
    );
  }

  /// `Explore Destination`
  String get exploreDestination {
    return Intl.message(
      'Explore Destination',
      name: 'exploreDestination',
      desc: '',
      args: [],
    );
  }

  /// `Best Offers`
  String get bestOffers {
    return Intl.message('Best Offers', name: 'bestOffers', desc: '', args: []);
  }

  /// `Book Your Flight`
  String get bookYourFlight {
    return Intl.message(
      'Book Your Flight',
      name: 'bookYourFlight',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get location {
    return Intl.message('Location', name: 'location', desc: '', args: []);
  }

  /// `Destination`
  String get destination {
    return Intl.message('Destination', name: 'destination', desc: '', args: []);
  }

  /// `Departure`
  String get departure {
    return Intl.message('Departure', name: 'departure', desc: '', args: []);
  }

  /// `Return`
  String get returnDate {
    return Intl.message('Return', name: 'returnDate', desc: '', args: []);
  }

  /// `Passenger`
  String get passenger {
    return Intl.message('Passenger', name: 'passenger', desc: '', args: []);
  }

  /// `Select Date`
  String get selectDate {
    return Intl.message('Select Date', name: 'selectDate', desc: '', args: []);
  }

  /// `One Way`
  String get oneWay {
    return Intl.message('One Way', name: 'oneWay', desc: '', args: []);
  }

  /// `Round Trip`
  String get roundTrip {
    return Intl.message('Round Trip', name: 'roundTrip', desc: '', args: []);
  }

  /// `Multicity`
  String get multicity {
    return Intl.message('Multicity', name: 'multicity', desc: '', args: []);
  }

  /// `Select Your Flight`
  String get selectYourFlight {
    return Intl.message(
      'Select Your Flight',
      name: 'selectYourFlight',
      desc: '',
      args: [],
    );
  }

  /// `Economy`
  String get economy {
    return Intl.message('Economy', name: 'economy', desc: '', args: []);
  }

  /// `No flights found`
  String get noFlightsFound {
    return Intl.message(
      'No flights found',
      name: 'noFlightsFound',
      desc: '',
      args: [],
    );
  }

  /// `Non-stop`
  String get nonStop {
    return Intl.message('Non-stop', name: 'nonStop', desc: '', args: []);
  }

  /// `{count} stops(s)`
  String stopsCount(Object count) {
    return Intl.message(
      '$count stops(s)',
      name: 'stopsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} passenger(s)`
  String passengersCount(Object count) {
    return Intl.message(
      '$count passenger(s)',
      name: 'passengersCount',
      desc: '',
      args: [count],
    );
  }

  /// `Failed to load boarding pass.\n(Connect to private network)`
  String get failedToLoadBoardingPass {
    return Intl.message(
      'Failed to load boarding pass.\n(Connect to private network)',
      name: 'failedToLoadBoardingPass',
      desc: '',
      args: [],
    );
  }

  /// `PRINT`
  String get print {
    return Intl.message('PRINT', name: 'print', desc: '', args: []);
  }

  /// `Airline`
  String get airline {
    return Intl.message('Airline', name: 'airline', desc: '', args: []);
  }

  /// `Date`
  String get date {
    return Intl.message('Date', name: 'date', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Class`
  String get flightClass {
    return Intl.message('Class', name: 'flightClass', desc: '', args: []);
  }

  /// `Gate`
  String get gate {
    return Intl.message('Gate', name: 'gate', desc: '', args: []);
  }

  /// `Terminal`
  String get terminal {
    return Intl.message('Terminal', name: 'terminal', desc: '', args: []);
  }

  /// `Flight`
  String get flight {
    return Intl.message('Flight', name: 'flight', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
