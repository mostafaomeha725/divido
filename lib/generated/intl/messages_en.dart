// imports...

import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "buildWealthTitle": MessageLookupByLibrary.simpleMessage(
      "Let’s Build Wealth Together",
    ),
    "camera": MessageLookupByLibrary.simpleMessage("Camera"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "choose_image_source": MessageLookupByLibrary.simpleMessage(
      "Choose image source",
    ),
    "continueAsGuest": MessageLookupByLibrary.simpleMessage(
      "Continue as guest",
    ),
    "earnRentalSubtitle": MessageLookupByLibrary.simpleMessage(
      "Earn rental income & your property share grows in value monthly.",
    ),
    "gallery": MessageLookupByLibrary.simpleMessage("Gallery"),
    "investLowEntrySubtitle": MessageLookupByLibrary.simpleMessage(
      "Invest in real estate with a low entry point & exit anytime.",
    ),
    "justTapSubtitle": MessageLookupByLibrary.simpleMessage(
      "Just tap, choose, and invest.",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "noBanksTitle": MessageLookupByLibrary.simpleMessage(
      "No banks. Minimal paperwork.",
    ),
    "ownRealEstateTitle": MessageLookupByLibrary.simpleMessage(
      "Own Real Estate, One Share at a Time.",
    ),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign up"),
    "startWith25kTitle": MessageLookupByLibrary.simpleMessage(
      "Start with Just 25K EGP",
    ),
    "trackReturnsTitle": MessageLookupByLibrary.simpleMessage(
      "Track Your Monthly Returns",
    ),
    "trustedByExpertsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Trusted by leading real estate experts & everyday investors building wealth.",
    ),
    "welcomeBack": MessageLookupByLibrary.simpleMessage("Welcome back!"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "dontHaveAccount": MessageLookupByLibrary.simpleMessage(
      "Don’t have an account?",
    ),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "continueWithFacebook": MessageLookupByLibrary.simpleMessage(
      "Continue with Facebook",
    ),
    "or": MessageLookupByLibrary.simpleMessage("or"),
    "createAccount": MessageLookupByLibrary.simpleMessage("Create Account"),
    "startOwningRealEstate": MessageLookupByLibrary.simpleMessage(
      "Start owning real estate today.",
    ),
    "fullName": MessageLookupByLibrary.simpleMessage("Full Name"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "thisFieldIsRequired": MessageLookupByLibrary.simpleMessage(
      "This field is required",
    ),
    "eightCharacters": MessageLookupByLibrary.simpleMessage("8+ characters"),
    "oneUpperLower": MessageLookupByLibrary.simpleMessage(
      "1 upper-case & 1 lower-case",
    ),
    "oneNumberOrSymbol": MessageLookupByLibrary.simpleMessage(
      "1 number or symbol",
    ),
    "alreadyhaveaccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account?",
    ),
    "enterPhoneNumberToReset": MessageLookupByLibrary.simpleMessage(
      "Enter your phone number to get a reset code.",
    ),
    "sendCode": MessageLookupByLibrary.simpleMessage("Send Code"),
    "atLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "At least 8 characters",
    ),
    "atLeastOneUpperCase": MessageLookupByLibrary.simpleMessage(
      "At least one upper-case letter",
    ),
    "atLeastOneLowerCase": MessageLookupByLibrary.simpleMessage(
      "At least one lower-case letter",
    ),
    "atLeastOneNumberOrSymbol": MessageLookupByLibrary.simpleMessage(
      "At least one number or symbol",
    ),
    "codeVerification": MessageLookupByLibrary.simpleMessage(
      "Code Verification",
    ),
    "weSentCodeTo": MessageLookupByLibrary.simpleMessage(
      "We have sent a verification code to",
    ),
    "resendCode": MessageLookupByLibrary.simpleMessage("Resend Code"),
    "createNewPassword": MessageLookupByLibrary.simpleMessage(
      "Create New Password",
    ),
    "enterStrongPassword": MessageLookupByLibrary.simpleMessage(
      "Enter a strong Password.",
    ),
    "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
    "confirmNewPassword": MessageLookupByLibrary.simpleMessage(
      "Confirm New Password",
    ),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "didntReceiveCode": MessageLookupByLibrary.simpleMessage(
      "Didn't receive Code?",
    ),
    "youCanResendIn": MessageLookupByLibrary.simpleMessage(
      "You can resend code in",
    ),
    "verify": MessageLookupByLibrary.simpleMessage("Verify"),
    "arabic": MessageLookupByLibrary.simpleMessage("Arabic"),
    "english": MessageLookupByLibrary.simpleMessage("English"),
  };
}
