// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(environment) => "API environment: ${environment}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "apiEnvironment": m0,
        "appName": MessageLookupByLibrary.simpleMessage("Base App"),
        "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "errorGeneric": MessageLookupByLibrary.simpleMessage(
            "Something went wrong. Please try again."),
        "loading": MessageLookupByLibrary.simpleMessage("Loading..."),
        "retry": MessageLookupByLibrary.simpleMessage("Retry"),
        "sampleCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "sampleCreate": MessageLookupByLibrary.simpleMessage("Create"),
        "sampleCreateError": MessageLookupByLibrary.simpleMessage(
            "Failed to create sample item"),
        "sampleCreated":
            MessageLookupByLibrary.simpleMessage("Sample item created"),
        "sampleEmpty":
            MessageLookupByLibrary.simpleMessage("No sample data yet"),
        "sampleItemDescription":
            MessageLookupByLibrary.simpleMessage("Description"),
        "sampleItemDescriptionHint":
            MessageLookupByLibrary.simpleMessage("Enter short description"),
        "sampleItemName": MessageLookupByLibrary.simpleMessage("Item name"),
        "sampleItemNameHint":
            MessageLookupByLibrary.simpleMessage("Enter item name"),
        "sampleItemsTitle":
            MessageLookupByLibrary.simpleMessage("Sample items"),
        "sampleLoadError":
            MessageLookupByLibrary.simpleMessage("Failed to load sample data"),
        "sampleLoaded":
            MessageLookupByLibrary.simpleMessage("Sample data loaded"),
        "sampleModuleDescription": MessageLookupByLibrary.simpleMessage(
            "Minimal CRUD template to serve as a reference for new modules."),
        "sampleModuleHint": MessageLookupByLibrary.simpleMessage(
            "Retrofit + json_serializable + Either left/right"),
        "sampleModuleTitle":
            MessageLookupByLibrary.simpleMessage("Sample module"),
        "sampleRefresh": MessageLookupByLibrary.simpleMessage("Refresh"),
        "sampleRequired":
            MessageLookupByLibrary.simpleMessage("Please enter an item name"),
        "sampleSave": MessageLookupByLibrary.simpleMessage("Save"),
        "save": MessageLookupByLibrary.simpleMessage("Save"),
        "snackbarError": MessageLookupByLibrary.simpleMessage("Error"),
        "snackbarSuccess": MessageLookupByLibrary.simpleMessage("Success"),
        "snackbarWarning": MessageLookupByLibrary.simpleMessage("Warning")
      };
}
