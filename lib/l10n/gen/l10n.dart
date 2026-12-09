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

class AppLocalization {
  AppLocalization();

  static AppLocalization? _current;

  static AppLocalization get current {
    assert(_current != null,
        'No instance of AppLocalization was loaded. Try to initialize the AppLocalization delegate before accessing AppLocalization.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppLocalization> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppLocalization();
      AppLocalization._current = instance;

      return instance;
    });
  }

  static AppLocalization of(BuildContext context) {
    final instance = AppLocalization.maybeOf(context);
    assert(instance != null,
        'No instance of AppLocalization present in the widget tree. Did you add AppLocalization.delegate in localizationsDelegates?');
    return instance!;
  }

  static AppLocalization? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalization>(context, AppLocalization);
  }

  /// `Base App`
  String get appName {
    return Intl.message(
      'Base App',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message(
      'Cancel',
      name: 'cancel',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get save {
    return Intl.message(
      'Save',
      name: 'save',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get confirm {
    return Intl.message(
      'Confirm',
      name: 'confirm',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get loading {
    return Intl.message(
      'Loading...',
      name: 'loading',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong. Please try again.`
  String get errorGeneric {
    return Intl.message(
      'Something went wrong. Please try again.',
      name: 'errorGeneric',
      desc: '',
      args: [],
    );
  }

  /// `Success`
  String get snackbarSuccess {
    return Intl.message(
      'Success',
      name: 'snackbarSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get snackbarError {
    return Intl.message(
      'Error',
      name: 'snackbarError',
      desc: '',
      args: [],
    );
  }

  /// `Warning`
  String get snackbarWarning {
    return Intl.message(
      'Warning',
      name: 'snackbarWarning',
      desc: '',
      args: [],
    );
  }

  /// `API environment: {environment}`
  String apiEnvironment(String environment) {
    return Intl.message(
      'API environment: $environment',
      name: 'apiEnvironment',
      desc: '',
      args: [environment],
    );
  }

  /// `Sample module`
  String get sampleModuleTitle {
    return Intl.message(
      'Sample module',
      name: 'sampleModuleTitle',
      desc: '',
      args: [],
    );
  }

  /// `Minimal CRUD template to serve as a reference for new modules.`
  String get sampleModuleDescription {
    return Intl.message(
      'Minimal CRUD template to serve as a reference for new modules.',
      name: 'sampleModuleDescription',
      desc: '',
      args: [],
    );
  }

  /// `Retrofit + json_serializable + Either left/right`
  String get sampleModuleHint {
    return Intl.message(
      'Retrofit + json_serializable + Either left/right',
      name: 'sampleModuleHint',
      desc: '',
      args: [],
    );
  }

  /// `Sample items`
  String get sampleItemsTitle {
    return Intl.message(
      'Sample items',
      name: 'sampleItemsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Item name`
  String get sampleItemName {
    return Intl.message(
      'Item name',
      name: 'sampleItemName',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get sampleItemDescription {
    return Intl.message(
      'Description',
      name: 'sampleItemDescription',
      desc: '',
      args: [],
    );
  }

  /// `Enter item name`
  String get sampleItemNameHint {
    return Intl.message(
      'Enter item name',
      name: 'sampleItemNameHint',
      desc: '',
      args: [],
    );
  }

  /// `Enter short description`
  String get sampleItemDescriptionHint {
    return Intl.message(
      'Enter short description',
      name: 'sampleItemDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `Create`
  String get sampleCreate {
    return Intl.message(
      'Create',
      name: 'sampleCreate',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get sampleSave {
    return Intl.message(
      'Save',
      name: 'sampleSave',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get sampleCancel {
    return Intl.message(
      'Cancel',
      name: 'sampleCancel',
      desc: '',
      args: [],
    );
  }

  /// `Refresh`
  String get sampleRefresh {
    return Intl.message(
      'Refresh',
      name: 'sampleRefresh',
      desc: '',
      args: [],
    );
  }

  /// `No sample data yet`
  String get sampleEmpty {
    return Intl.message(
      'No sample data yet',
      name: 'sampleEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Sample item created`
  String get sampleCreated {
    return Intl.message(
      'Sample item created',
      name: 'sampleCreated',
      desc: '',
      args: [],
    );
  }

  /// `Sample data loaded`
  String get sampleLoaded {
    return Intl.message(
      'Sample data loaded',
      name: 'sampleLoaded',
      desc: '',
      args: [],
    );
  }

  /// `Failed to load sample data`
  String get sampleLoadError {
    return Intl.message(
      'Failed to load sample data',
      name: 'sampleLoadError',
      desc: '',
      args: [],
    );
  }

  /// `Failed to create sample item`
  String get sampleCreateError {
    return Intl.message(
      'Failed to create sample item',
      name: 'sampleCreateError',
      desc: '',
      args: [],
    );
  }

  /// `Please enter an item name`
  String get sampleRequired {
    return Intl.message(
      'Please enter an item name',
      name: 'sampleRequired',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalization> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'vi'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppLocalization> load(Locale locale) => AppLocalization.load(locale);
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
