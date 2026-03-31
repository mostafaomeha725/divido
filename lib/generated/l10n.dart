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
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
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
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Choose image source`
  String get choose_image_source {
    return Intl.message(
      'Choose image source',
      name: 'choose_image_source',
      desc: '',
      args: [],
    );
  }

  /// `Gallery`
  String get gallery {
    return Intl.message(
      'Gallery',
      name: 'gallery',
      desc: '',
      args: [],
    );
  }

  /// `Camera`
  String get camera {
    return Intl.message(
      'Camera',
      name: 'camera',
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

  /// `Trusted by`
  String get trustedBy {
    return Intl.message(
      'Trusted by',
      name: 'trustedBy',
      desc: '',
      args: [],
    );
  }

  /// `Arabic`
  String get arabic {
    return Intl.message(
      'Arabic',
      name: 'arabic',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get english {
    return Intl.message(
      'English',
      name: 'english',
      desc: '',
      args: [],
    );
  }

  /// `Own Real Estate, One Share at a Time.`
  String get ownRealEstateTitle {
    return Intl.message(
      'Own Real Estate, One Share at a Time.',
      name: 'ownRealEstateTitle',
      desc: '',
      args: [],
    );
  }

  /// `Just tap, choose, and invest.`
  String get justTapSubtitle {
    return Intl.message(
      'Just tap, choose, and invest.',
      name: 'justTapSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `No banks. Minimal paperwork.`
  String get noBanksTitle {
    return Intl.message(
      'No banks. Minimal paperwork.',
      name: 'noBanksTitle',
      desc: '',
      args: [],
    );
  }

  /// `Invest in real estate with a low entry point & exit anytime.`
  String get investLowEntrySubtitle {
    return Intl.message(
      'Invest in real estate with a low entry point & exit anytime.',
      name: 'investLowEntrySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Start with Just 25K EGP`
  String get startWith25kTitle {
    return Intl.message(
      'Start with Just 25K EGP',
      name: 'startWith25kTitle',
      desc: '',
      args: [],
    );
  }

  /// `Earn rental income & your property share grows in value monthly.`
  String get earnRentalSubtitle {
    return Intl.message(
      'Earn rental income & your property share grows in value monthly.',
      name: 'earnRentalSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Track Your Monthly Returns`
  String get trackReturnsTitle {
    return Intl.message(
      'Track Your Monthly Returns',
      name: 'trackReturnsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Trusted by leading real estate experts & everyday investors building wealth.`
  String get trustedByExpertsSubtitle {
    return Intl.message(
      'Trusted by leading real estate experts & everyday investors building wealth.',
      name: 'trustedByExpertsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Let's Build Wealth Together`
  String get buildWealthTitle {
    return Intl.message(
      'Let\'s Build Wealth Together',
      name: 'buildWealthTitle',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get login {
    return Intl.message(
      'Login',
      name: 'login',
      desc: '',
      args: [],
    );
  }

  /// `Continue as guest`
  String get continueAsGuest {
    return Intl.message(
      'Continue as guest',
      name: 'continueAsGuest',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back!`
  String get welcomeBack {
    return Intl.message(
      'Welcome back!',
      name: 'welcomeBack',
      desc: '',
      args: [],
    );
  }

  /// `Phone Number`
  String get phoneNumber {
    return Intl.message(
      'Phone Number',
      name: 'phoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message(
      'Password',
      name: 'password',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Don't have an account?`
  String get dontHaveAccount {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dontHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message(
      'Sign Up',
      name: 'signUp',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Facebook`
  String get continueWithFacebook {
    return Intl.message(
      'Continue with Facebook',
      name: 'continueWithFacebook',
      desc: '',
      args: [],
    );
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

  /// `Already have an account?`
  String get alreadyhaveaccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyhaveaccount',
      desc: '',
      args: [],
    );
  }

  /// `Start owning real estate today.`
  String get startOwningRealEstate {
    return Intl.message(
      'Start owning real estate today.',
      name: 'startOwningRealEstate',
      desc: '',
      args: [],
    );
  }

  /// `Full Name`
  String get fullName {
    return Intl.message(
      'Full Name',
      name: 'fullName',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get email {
    return Intl.message(
      'Email',
      name: 'email',
      desc: '',
      args: [],
    );
  }

  /// `This field is required`
  String get thisFieldIsRequired {
    return Intl.message(
      'This field is required',
      name: 'thisFieldIsRequired',
      desc: '',
      args: [],
    );
  }

  /// `8+ characters`
  String get eightCharacters {
    return Intl.message(
      '8+ characters',
      name: 'eightCharacters',
      desc: '',
      args: [],
    );
  }

  /// `1 upper-case & 1 lower-case`
  String get oneUpperLower {
    return Intl.message(
      '1 upper-case & 1 lower-case',
      name: 'oneUpperLower',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number to get a reset code.`
  String get enterPhone {
    return Intl.message(
      'Enter your phone number to get a reset code.',
      name: 'enterPhone',
      desc: '',
      args: [],
    );
  }

  /// `Send Code`
  String get sendCode {
    return Intl.message(
      'Send Code',
      name: 'sendCode',
      desc: '',
      args: [],
    );
  }

  /// `At least 8 characters`
  String get atLeast8Chars {
    return Intl.message(
      'At least 8 characters',
      name: 'atLeast8Chars',
      desc: '',
      args: [],
    );
  }

  /// `At least one upper-case letter`
  String get atLeastUpper {
    return Intl.message(
      'At least one upper-case letter',
      name: 'atLeastUpper',
      desc: '',
      args: [],
    );
  }

  /// `At least one lower-case letter`
  String get atLeastLower {
    return Intl.message(
      'At least one lower-case letter',
      name: 'atLeastLower',
      desc: '',
      args: [],
    );
  }

  /// `At least one number or symbol`
  String get atLeastNumberOrSymbol {
    return Intl.message(
      'At least one number or symbol',
      name: 'atLeastNumberOrSymbol',
      desc: '',
      args: [],
    );
  }

  /// `Code Verification`
  String get codeVerification {
    return Intl.message(
      'Code Verification',
      name: 'codeVerification',
      desc: '',
      args: [],
    );
  }

  /// `We have sent a verification code to`
  String get codeSentTo {
    return Intl.message(
      'We have sent a verification code to',
      name: 'codeSentTo',
      desc: '',
      args: [],
    );
  }

  /// `Resend Code`
  String get resendCode {
    return Intl.message(
      'Resend Code',
      name: 'resendCode',
      desc: '',
      args: [],
    );
  }

  /// `Create New Password`
  String get createNewPassword {
    return Intl.message(
      'Create New Password',
      name: 'createNewPassword',
      desc: '',
      args: [],
    );
  }

  /// `Enter a strong Password.`
  String get enterStrongPassword {
    return Intl.message(
      'Enter a strong Password.',
      name: 'enterStrongPassword',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get newPassword {
    return Intl.message(
      'New Password',
      name: 'newPassword',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get confirmNewPassword {
    return Intl.message(
      'Confirm New Password',
      name: 'confirmNewPassword',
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

  /// `Didn't receive Code?`
  String get didntReceiveCode {
    return Intl.message(
      'Didn\'t receive Code?',
      name: 'didntReceiveCode',
      desc: '',
      args: [],
    );
  }

  /// `You can resend code in`
  String get resendAfter {
    return Intl.message(
      'You can resend code in',
      name: 'resendAfter',
      desc: '',
      args: [],
    );
  }

  /// `Verify`
  String get verify {
    return Intl.message(
      'Verify',
      name: 'verify',
      desc: '',
      args: [],
    );
  }

  /// `Setup Your Profile`
  String get setupProfileTitle {
    return Intl.message(
      'Setup Your Profile',
      name: 'setupProfileTitle',
      desc: '',
      args: [],
    );
  }

  /// `Regulations require us to verify your information`
  String get regulationMessage {
    return Intl.message(
      'Regulations require us to verify your information',
      name: 'regulationMessage',
      desc: '',
      args: [],
    );
  }

  /// `Info`
  String get info {
    return Intl.message(
      'Info',
      name: 'info',
      desc: '',
      args: [],
    );
  }

  /// `Verification`
  String get verification {
    return Intl.message(
      'Verification',
      name: 'verification',
      desc: '',
      args: [],
    );
  }

  /// `Agreement`
  String get agreement {
    return Intl.message(
      'Agreement',
      name: 'agreement',
      desc: '',
      args: [],
    );
  }

  /// `Date of Birth`
  String get dob {
    return Intl.message(
      'Date of Birth',
      name: 'dob',
      desc: '',
      args: [],
    );
  }

  /// `Want to continue later?`
  String get continueLater {
    return Intl.message(
      'Want to continue later?',
      name: 'continueLater',
      desc: '',
      args: [],
    );
  }

  /// `Skip for Now`
  String get skip {
    return Intl.message(
      'Skip for Now',
      name: 'skip',
      desc: '',
      args: [],
    );
  }

  /// `Secure`
  String get secure {
    return Intl.message(
      'Secure',
      name: 'secure',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get next {
    return Intl.message(
      'Next',
      name: 'next',
      desc: '',
      args: [],
    );
  }

  /// `Job Status`
  String get jobStatusTitle {
    return Intl.message(
      'Job Status',
      name: 'jobStatusTitle',
      desc: '',
      args: [],
    );
  }

  /// `Employed`
  String get employed {
    return Intl.message(
      'Employed',
      name: 'employed',
      desc: '',
      args: [],
    );
  }

  /// `Retired`
  String get retired {
    return Intl.message(
      'Retired',
      name: 'retired',
      desc: '',
      args: [],
    );
  }

  /// `Student`
  String get student {
    return Intl.message(
      'Student',
      name: 'student',
      desc: '',
      args: [],
    );
  }

  /// `Self-employed`
  String get selfEmployed {
    return Intl.message(
      'Self-employed',
      name: 'selfEmployed',
      desc: '',
      args: [],
    );
  }

  /// `Your data is encrypted and secure`
  String get securityNote {
    return Intl.message(
      'Your data is encrypted and secure',
      name: 'securityNote',
      desc: '',
      args: [],
    );
  }

  /// `We use industry-standard encryption to keep your personal and financial information safe.`
  String get encryptionInfo {
    return Intl.message(
      'We use industry-standard encryption to keep your personal and financial information safe.',
      name: 'encryptionInfo',
      desc: '',
      args: [],
    );
  }

  /// `Choose Your Verification Method`
  String get chooseVerificationTitle {
    return Intl.message(
      'Choose Your Verification Method',
      name: 'chooseVerificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose one method from below to verify your account`
  String get chooseVerificationDescription {
    return Intl.message(
      'Choose one method from below to verify your account',
      name: 'chooseVerificationDescription',
      desc: '',
      args: [],
    );
  }

  /// `National ID Card`
  String get nationalId {
    return Intl.message(
      'National ID Card',
      name: 'nationalId',
      desc: '',
      args: [],
    );
  }

  /// `Your Passport`
  String get passport {
    return Intl.message(
      'Your Passport',
      name: 'passport',
      desc: '',
      args: [],
    );
  }

  /// `Identity verification`
  String get identityVerification {
    return Intl.message(
      'Identity verification',
      name: 'identityVerification',
      desc: '',
      args: [],
    );
  }

  /// `Hold your National ID clearly next to your face.`
  String get idInstruction {
    return Intl.message(
      'Hold your National ID clearly next to your face.',
      name: 'idInstruction',
      desc: '',
      args: [],
    );
  }

  /// `Follow the below tips:`
  String get tipsTitle {
    return Intl.message(
      'Follow the below tips:',
      name: 'tipsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Capture`
  String get capture {
    return Intl.message(
      'Capture',
      name: 'capture',
      desc: '',
      args: [],
    );
  }

  /// `The Front National ID Card`
  String get frontId {
    return Intl.message(
      'The Front National ID Card',
      name: 'frontId',
      desc: '',
      args: [],
    );
  }

  /// `Got it`
  String get gotIt {
    return Intl.message(
      'Got it',
      name: 'gotIt',
      desc: '',
      args: [],
    );
  }

  /// `Now Flip Your National Id`
  String get flipYourNationalId {
    return Intl.message(
      'Now Flip Your National Id',
      name: 'flipYourNationalId',
      desc: '',
      args: [],
    );
  }

  /// `Please turn your ID card to the back side and make sure all details are clearly visible`
  String get turnIdBackInstruction {
    return Intl.message(
      'Please turn your ID card to the back side and make sure all details are clearly visible',
      name: 'turnIdBackInstruction',
      desc: '',
      args: [],
    );
  }

  /// `We are required by law to ask for this`
  String get legalRequirementNotice {
    return Intl.message(
      'We are required by law to ask for this',
      name: 'legalRequirementNotice',
      desc: '',
      args: [],
    );
  }

  /// `The Back National ID Card`
  String get backNationalIdCard {
    return Intl.message(
      'The Back National ID Card',
      name: 'backNationalIdCard',
      desc: '',
      args: [],
    );
  }

  /// `Capture the Back of your Egyptian national ID`
  String get captureBackId {
    return Intl.message(
      'Capture the Back of your Egyptian national ID',
      name: 'captureBackId',
      desc: '',
      args: [],
    );
  }

  /// `Upload your passport`
  String get uploadYourPassport {
    return Intl.message(
      'Upload your passport',
      name: 'uploadYourPassport',
      desc: '',
      args: [],
    );
  }

  /// `You are almost done!`
  String get youreAlmostDone {
    return Intl.message(
      'You are almost done!',
      name: 'youreAlmostDone',
      desc: '',
      args: [],
    );
  }

  /// `Here are few things that we need to check by law :`
  String get legalCheckNotice {
    return Intl.message(
      'Here are few things that we need to check by law :',
      name: 'legalCheckNotice',
      desc: '',
      args: [],
    );
  }

  /// `Profile Submitted Successfully !`
  String get profileSubmitted {
    return Intl.message(
      'Profile Submitted Successfully !',
      name: 'profileSubmitted',
      desc: '',
      args: [],
    );
  }

  /// `Your account is now under review for approval. This usually takes up to 24 hours. We’ll notify you as soon as it's ready.`
  String get underReview {
    return Intl.message(
      'Your account is now under review for approval. This usually takes up to 24 hours. We’ll notify you as soon as it\'s ready.',
      name: 'underReview',
      desc: '',
      args: [],
    );
  }

  /// `I agree to the`
  String get agreeTo {
    return Intl.message(
      'I agree to the',
      name: 'agreeTo',
      desc: '',
      args: [],
    );
  }

  /// `Terms & Conditions`
  String get termsAndConditions {
    return Intl.message(
      'Terms & Conditions',
      name: 'termsAndConditions',
      desc: '',
      args: [],
    );
  }

  /// `that govern the use of this app and its services.`
  String get termsUsageNotice {
    return Intl.message(
      'that govern the use of this app and its services.',
      name: 'termsUsageNotice',
      desc: '',
      args: [],
    );
  }

  /// `I understand how my data is collected, stored, and used as described in the`
  String get dataPolicyPrefix {
    return Intl.message(
      'I understand how my data is collected, stored, and used as described in the',
      name: 'dataPolicyPrefix',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy.`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy.',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `I agree to receive updates, verification codes, and service-related messages via email or phone`
  String get agreementUpdates {
    return Intl.message(
      'I agree to receive updates, verification codes, and service-related messages via email or phone',
      name: 'agreementUpdates',
      desc: '',
      args: [],
    );
  }

  /// `am not a 5% shareholder or senior executive at a publicly traded company`
  String get shareholderStatement {
    return Intl.message(
      'am not a 5% shareholder or senior executive at a publicly traded company',
      name: 'shareholderStatement',
      desc: '',
      args: [],
    );
  }

  /// `1 number or symbol`
  String get oneNumberOrSymbol {
    return Intl.message(
      '1 number or symbol',
      name: 'oneNumberOrSymbol',
      desc: '',
      args: [],
    );
  }

  /// `Start Now`
  String get startNow {
    return Intl.message(
      'Start Now',
      name: 'startNow',
      desc: '',
      args: [],
    );
  }

  /// `Agree and Submit`
  String get agreeAndSubmit {
    return Intl.message(
      'Agree and Submit',
      name: 'agreeAndSubmit',
      desc: '',
      args: [],
    );
  }

  /// `I am an investor on the platform`
  String get iAmInvestor {
    return Intl.message(
      'I am an investor on the platform',
      name: 'iAmInvestor',
      desc: '',
      args: [],
    );
  }

  /// `I am a new user`
  String get iAmNewUser {
    return Intl.message(
      'I am a new user',
      name: 'iAmNewUser',
      desc: '',
      args: [],
    );
  }

  /// `Continue`
  String get continueText {
    return Intl.message(
      'Continue',
      name: 'continueText',
      desc: '',
      args: [],
    );
  }

  /// `Help`
  String get help {
    return Intl.message(
      'Help',
      name: 'help',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message(
      'Done',
      name: 'done',
      desc: '',
      args: [],
    );
  }

  /// `New User`
  String get newUser {
    return Intl.message(
      'New User',
      name: 'newUser',
      desc: '',
      args: [],
    );
  }

  /// `I'm an Existing User`
  String get existingUser {
    return Intl.message(
      'I\'m an Existing User',
      name: 'existingUser',
      desc: '',
      args: [],
    );
  }

  /// `Chat With Us`
  String get chatWithUs {
    return Intl.message(
      'Chat With Us',
      name: 'chatWithUs',
      desc: '',
      args: [],
    );
  }

  /// `Enter your message`
  String get enterYourMessage {
    return Intl.message(
      'Enter your message',
      name: 'enterYourMessage',
      desc: '',
      args: [],
    );
  }

  /// `Start with 25K EGP.`
  String get startWith25k {
    return Intl.message(
      'Start with 25K EGP.',
      name: 'startWith25k',
      desc: '',
      args: [],
    );
  }

  /// `Start your real estate journey today with high-return properties starting at just 25K EGP. Limited spots available!`
  String get realEstateJourney {
    return Intl.message(
      'Start your real estate journey today with high-return properties starting at just 25K EGP. Limited spots available!',
      name: 'realEstateJourney',
      desc: '',
      args: [],
    );
  }

  /// `Learn More`
  String get learnMore {
    return Intl.message(
      'Learn More',
      name: 'learnMore',
      desc: '',
      args: [],
    );
  }

  /// `Complete`
  String get complete {
    return Intl.message(
      'Complete',
      name: 'complete',
      desc: '',
      args: [],
    );
  }

  /// `Almost There!`
  String get almostThere {
    return Intl.message(
      'Almost There!',
      name: 'almostThere',
      desc: '',
      args: [],
    );
  }

  /// `Complete your profile to unlock full access.`
  String get completeProfile {
    return Intl.message(
      'Complete your profile to unlock full access.',
      name: 'completeProfile',
      desc: '',
      args: [],
    );
  }

  /// `Investment Term`
  String get investmentTerm {
    return Intl.message(
      'Investment Term',
      name: 'investmentTerm',
      desc: '',
      args: [],
    );
  }

  /// `Total Return`
  String get totalReturn {
    return Intl.message(
      'Total Return',
      name: 'totalReturn',
      desc: '',
      args: [],
    );
  }

  /// `Net Yield`
  String get netYield {
    return Intl.message(
      'Net Yield',
      name: 'netYield',
      desc: '',
      args: [],
    );
  }

  /// `Annualized Return`
  String get annualizedReturn {
    return Intl.message(
      'Annualized Return',
      name: 'annualizedReturn',
      desc: '',
      args: [],
    );
  }

  /// `Investor`
  String get investor {
    return Intl.message(
      'Investor',
      name: 'investor',
      desc: '',
      args: [],
    );
  }

  /// `Days Left`
  String get daysLeft {
    return Intl.message(
      'Days Left',
      name: 'daysLeft',
      desc: '',
      args: [],
    );
  }

  /// `Invest Now`
  String get investNow {
    return Intl.message(
      'Invest Now',
      name: 'investNow',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get available {
    return Intl.message(
      'Available',
      name: 'available',
      desc: '',
      args: [],
    );
  }

  /// `Funded`
  String get funded {
    return Intl.message(
      'Funded',
      name: 'funded',
      desc: '',
      args: [],
    );
  }

  /// `Exited`
  String get exited {
    return Intl.message(
      'Exited',
      name: 'exited',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get home {
    return Intl.message(
      'Home',
      name: 'home',
      desc: '',
      args: [],
    );
  }

  /// `Wallet`
  String get wallet {
    return Intl.message(
      'Wallet',
      name: 'wallet',
      desc: '',
      args: [],
    );
  }

  /// `Investments`
  String get investments {
    return Intl.message(
      'Investments',
      name: 'investments',
      desc: '',
      args: [],
    );
  }

  /// `Rewards`
  String get rewards {
    return Intl.message(
      'Rewards',
      name: 'rewards',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message(
      'Profile',
      name: 'profile',
      desc: '',
      args: [],
    );
  }

  /// `Ready`
  String get ready {
    return Intl.message(
      'Ready',
      name: 'ready',
      desc: '',
      args: [],
    );
  }

  /// `Turn on notifications`
  String get turnOnNotifications {
    return Intl.message(
      'Turn on notifications',
      name: 'turnOnNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Turn on notifications for real-time investment updates.`
  String get turnOnNotificationsDescription {
    return Intl.message(
      'Turn on notifications for real-time investment updates.',
      name: 'turnOnNotificationsDescription',
      desc: '',
      args: [],
    );
  }

  /// `Not Now`
  String get notNow {
    return Intl.message(
      'Not Now',
      name: 'notNow',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get notifications {
    return Intl.message(
      'Notifications',
      name: 'notifications',
      desc: '',
      args: [],
    );
  }

  /// `No New Notifications`
  String get noNewNotifications {
    return Intl.message(
      'No New Notifications',
      name: 'noNewNotifications',
      desc: '',
      args: [],
    );
  }

  /// `You're all caught up!`
  String get caughtUp {
    return Intl.message(
      'You\'re all caught up!',
      name: 'caughtUp',
      desc: '',
      args: [],
    );
  }

  /// `We'll let you know as soon as there's something new.`
  String get letYouKnow {
    return Intl.message(
      'We\'ll let you know as soon as there\'s something new.',
      name: 'letYouKnow',
      desc: '',
      args: [],
    );
  }

  /// `See previous notifications`
  String get seePreviousNotifications {
    return Intl.message(
      'See previous notifications',
      name: 'seePreviousNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get today {
    return Intl.message(
      'Today',
      name: 'today',
      desc: '',
      args: [],
    );
  }

  /// `Yesterday`
  String get yesterday {
    return Intl.message(
      'Yesterday',
      name: 'yesterday',
      desc: '',
      args: [],
    );
  }

  /// `Earliest`
  String get earliest {
    return Intl.message(
      'Earliest',
      name: 'earliest',
      desc: '',
      args: [],
    );
  }

  /// `Complete account Setup`
  String get completeAccountSetup {
    return Intl.message(
      'Complete account Setup',
      name: 'completeAccountSetup',
      desc: '',
      args: [],
    );
  }

  /// `Regulations require us to verify your information before you can invest`
  String get regulationsInfo {
    return Intl.message(
      'Regulations require us to verify your information before you can invest',
      name: 'regulationsInfo',
      desc: '',
      args: [],
    );
  }

  /// `Step 1`
  String get step1 {
    return Intl.message(
      'Step 1',
      name: 'step1',
      desc: '',
      args: [],
    );
  }

  /// `Step 2`
  String get step2 {
    return Intl.message(
      'Step 2',
      name: 'step2',
      desc: '',
      args: [],
    );
  }

  /// `Step 3`
  String get step3 {
    return Intl.message(
      'Step 3',
      name: 'step3',
      desc: '',
      args: [],
    );
  }

  /// `Step 4`
  String get step4 {
    return Intl.message(
      'Step 4',
      name: 'step4',
      desc: '',
      args: [],
    );
  }

  /// `Account Creation`
  String get accountCreation {
    return Intl.message(
      'Account Creation',
      name: 'accountCreation',
      desc: '',
      args: [],
    );
  }

  /// `Do this later`
  String get doThisLater {
    return Intl.message(
      'Do this later',
      name: 'doThisLater',
      desc: '',
      args: [],
    );
  }

  /// `Personal Information`
  String get personalInformation {
    return Intl.message(
      'Personal Information',
      name: 'personalInformation',
      desc: '',
      args: [],
    );
  }

  /// `My Wallet`
  String get my_wallet {
    return Intl.message(
      'My Wallet',
      name: 'my_wallet',
      desc: '',
      args: [],
    );
  }

  /// `Total Balance`
  String get total_balance {
    return Intl.message(
      'Total Balance',
      name: 'total_balance',
      desc: '',
      args: [],
    );
  }

  /// `Rewards Balance`
  String get rewards_balance {
    return Intl.message(
      'Rewards Balance',
      name: 'rewards_balance',
      desc: '',
      args: [],
    );
  }

  /// `Deposit`
  String get deposit {
    return Intl.message(
      'Deposit',
      name: 'deposit',
      desc: '',
      args: [],
    );
  }

  /// `Withdraw`
  String get withdraw {
    return Intl.message(
      'Withdraw',
      name: 'withdraw',
      desc: '',
      args: [],
    );
  }

  /// `Protecting Your Financial Future`
  String get protecting_future {
    return Intl.message(
      'Protecting Your Financial Future',
      name: 'protecting_future',
      desc: '',
      args: [],
    );
  }

  /// `We use advanced security protocols to keep your funds safe at all times.`
  String get security_info {
    return Intl.message(
      'We use advanced security protocols to keep your funds safe at all times.',
      name: 'security_info',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get completed {
    return Intl.message(
      'Completed',
      name: 'completed',
      desc: '',
      args: [],
    );
  }

  /// `Withdrawal`
  String get withdrawal {
    return Intl.message(
      'Withdrawal',
      name: 'withdrawal',
      desc: '',
      args: [],
    );
  }

  /// `View All Transactions`
  String get view_all_transactions {
    return Intl.message(
      'View All Transactions',
      name: 'view_all_transactions',
      desc: '',
      args: [],
    );
  }

  /// `My Cards`
  String get my_cards {
    return Intl.message(
      'My Cards',
      name: 'my_cards',
      desc: '',
      args: [],
    );
  }

  /// `Add a card to enable instant deposits from anywhere in the world.`
  String get add_card_info {
    return Intl.message(
      'Add a card to enable instant deposits from anywhere in the world.',
      name: 'add_card_info',
      desc: '',
      args: [],
    );
  }

  /// `Add New Card`
  String get add_new_card {
    return Intl.message(
      'Add New Card',
      name: 'add_new_card',
      desc: '',
      args: [],
    );
  }

  /// `My Bank Accounts`
  String get my_bank_accounts {
    return Intl.message(
      'My Bank Accounts',
      name: 'my_bank_accounts',
      desc: '',
      args: [],
    );
  }

  /// `Link a bank account to fund your wallet or withdraw earnings securely.`
  String get add_bank_info {
    return Intl.message(
      'Link a bank account to fund your wallet or withdraw earnings securely.',
      name: 'add_bank_info',
      desc: '',
      args: [],
    );
  }

  /// `Add New Bank Account`
  String get add_new_bank_account {
    return Intl.message(
      'Add New Bank Account',
      name: 'add_new_bank_account',
      desc: '',
      args: [],
    );
  }

  /// `Your balance`
  String get your_balance {
    return Intl.message(
      'Your balance',
      name: 'your_balance',
      desc: '',
      args: [],
    );
  }

  /// `Withdrawal Amount`
  String get withdrawal_amount {
    return Intl.message(
      'Withdrawal Amount',
      name: 'withdrawal_amount',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 100.00EGP`
  String get minimum_amount {
    return Intl.message(
      'Minimum 100.00EGP',
      name: 'minimum_amount',
      desc: '',
      args: [],
    );
  }

  /// `Choose Card`
  String get choose_card {
    return Intl.message(
      'Choose Card',
      name: 'choose_card',
      desc: '',
      args: [],
    );
  }

  /// `Banque Misr`
  String get banque_misr {
    return Intl.message(
      'Banque Misr',
      name: 'banque_misr',
      desc: '',
      args: [],
    );
  }

  /// `Bank CIB`
  String get bank_cib {
    return Intl.message(
      'Bank CIB',
      name: 'bank_cib',
      desc: '',
      args: [],
    );
  }

  /// `Add New Bank`
  String get add_new_bank {
    return Intl.message(
      'Add New Bank',
      name: 'add_new_bank',
      desc: '',
      args: [],
    );
  }

  /// `Latest Activity`
  String get latestActivity {
    return Intl.message(
      'Latest Activity',
      name: 'latestActivity',
      desc: '',
      args: [],
    );
  }

  /// `No activity yet`
  String get noActivityYet {
    return Intl.message(
      'No activity yet',
      name: 'noActivityYet',
      desc: '',
      args: [],
    );
  }

  /// `Your recent transactions will appear here\nonce you start using your wallet.`
  String get recentTransactionsPlaceholder {
    return Intl.message(
      'Your recent transactions will appear here\nonce you start using your wallet.',
      name: 'recentTransactionsPlaceholder',
      desc: '',
      args: [],
    );
  }

  /// `Refer Now`
  String get referNow {
    return Intl.message(
      'Refer Now',
      name: 'referNow',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get all {
    return Intl.message(
      'All',
      name: 'all',
      desc: '',
      args: [],
    );
  }

  /// `View your assets in your preferred currency`
  String get viewAssets {
    return Intl.message(
      'View your assets in your preferred currency',
      name: 'viewAssets',
      desc: '',
      args: [],
    );
  }

  /// `All property prices are in EGP.`
  String get propertyPricesEg {
    return Intl.message(
      'All property prices are in EGP.',
      name: 'propertyPricesEg',
      desc: '',
      args: [],
    );
  }

  /// `Displayed amounts in other currencies are estimated for local reference only.`
  String get propertyPricesNote {
    return Intl.message(
      'Displayed amounts in other currencies are estimated for local reference only.',
      name: 'propertyPricesNote',
      desc: '',
      args: [],
    );
  }

  /// `All transactions are processed in EGP`
  String get transactionsEg {
    return Intl.message(
      'All transactions are processed in EGP',
      name: 'transactionsEg',
      desc: '',
      args: [],
    );
  }

  /// `Your funds are securely held and settled in Egyptian Pounds.`
  String get transactionsNote {
    return Intl.message(
      'Your funds are securely held and settled in Egyptian Pounds.',
      name: 'transactionsNote',
      desc: '',
      args: [],
    );
  }

  /// `Display currency is for reference only`
  String get displayCurrencyNote {
    return Intl.message(
      'Display currency is for reference only',
      name: 'displayCurrencyNote',
      desc: '',
      args: [],
    );
  }

  /// `Converted values shown in your preferred currency are estimates.`
  String get convertedValuesNote {
    return Intl.message(
      'Converted values shown in your preferred currency are estimates.',
      name: 'convertedValuesNote',
      desc: '',
      args: [],
    );
  }

  /// `Card Number`
  String get cardNumber {
    return Intl.message(
      'Card Number',
      name: 'cardNumber',
      desc: '',
      args: [],
    );
  }

  /// `Cardholder Name`
  String get cardholderName {
    return Intl.message(
      'Cardholder Name',
      name: 'cardholderName',
      desc: '',
      args: [],
    );
  }

  /// `Placeholder Name`
  String get placeholderName {
    return Intl.message(
      'Placeholder Name',
      name: 'placeholderName',
      desc: '',
      args: [],
    );
  }

  /// `CVV`
  String get cvv {
    return Intl.message(
      'CVV',
      name: 'cvv',
      desc: '',
      args: [],
    );
  }

  /// `Expiration Date`
  String get expirationDate {
    return Intl.message(
      'Expiration Date',
      name: 'expirationDate',
      desc: '',
      args: [],
    );
  }

  /// `Add Card`
  String get addCard {
    return Intl.message(
      'Add Card',
      name: 'addCard',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message(
      'Country',
      name: 'country',
      desc: '',
      args: [],
    );
  }

  /// `Banque MISR`
  String get banqueMisr {
    return Intl.message(
      'Banque MISR',
      name: 'banqueMisr',
      desc: '',
      args: [],
    );
  }

  /// `CIB`
  String get cib {
    return Intl.message(
      'CIB',
      name: 'cib',
      desc: '',
      args: [],
    );
  }

  /// `Account Holder Name`
  String get accountHolderName {
    return Intl.message(
      'Account Holder Name',
      name: 'accountHolderName',
      desc: '',
      args: [],
    );
  }

  /// `Enter account holder's full name`
  String get enterAccountHolder {
    return Intl.message(
      'Enter account holder\'s full name',
      name: 'enterAccountHolder',
      desc: '',
      args: [],
    );
  }

  /// `IBAN (International Bank Account Number)`
  String get iban {
    return Intl.message(
      'IBAN (International Bank Account Number)',
      name: 'iban',
      desc: '',
      args: [],
    );
  }

  /// `Enter your IBAN`
  String get enterIban {
    return Intl.message(
      'Enter your IBAN',
      name: 'enterIban',
      desc: '',
      args: [],
    );
  }

  /// `Save Card`
  String get saveCard {
    return Intl.message(
      'Save Card',
      name: 'saveCard',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get paymentMethod {
    return Intl.message(
      'Payment Method',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  /// `Card`
  String get card {
    return Intl.message(
      'Card',
      name: 'card',
      desc: '',
      args: [],
    );
  }

  /// `Bank`
  String get bank {
    return Intl.message(
      'Bank',
      name: 'bank',
      desc: '',
      args: [],
    );
  }

  /// `Apple Pay`
  String get applePay {
    return Intl.message(
      'Apple Pay',
      name: 'applePay',
      desc: '',
      args: [],
    );
  }

  /// `Add new Apple Pay`
  String get addNewApplePay {
    return Intl.message(
      'Add new Apple Pay',
      name: 'addNewApplePay',
      desc: '',
      args: [],
    );
  }

  /// `Funds Added Successfully`
  String get fundsAdded {
    return Intl.message(
      'Funds Added Successfully',
      name: 'fundsAdded',
      desc: '',
      args: [],
    );
  }

  /// `has been added to your wallet.`
  String get fundsAddedNote {
    return Intl.message(
      'has been added to your wallet.',
      name: 'fundsAddedNote',
      desc: '',
      args: [],
    );
  }

  /// `Make Another Deposit`
  String get makeAnotherDeposit {
    return Intl.message(
      'Make Another Deposit',
      name: 'makeAnotherDeposit',
      desc: '',
      args: [],
    );
  }

  /// `View Wallet`
  String get viewWallet {
    return Intl.message(
      'View Wallet',
      name: 'viewWallet',
      desc: '',
      args: [],
    );
  }

  /// `Card number must be 16 digits`
  String get cardNumber16Digits {
    return Intl.message(
      'Card number must be 16 digits',
      name: 'cardNumber16Digits',
      desc: '',
      args: [],
    );
  }

  /// `CVV must be 3 digits`
  String get cvv3Digits {
    return Intl.message(
      'CVV must be 3 digits',
      name: 'cvv3Digits',
      desc: '',
      args: [],
    );
  }

  /// `Invalid expiration date`
  String get invalidExpirationDate {
    return Intl.message(
      'Invalid expiration date',
      name: 'invalidExpirationDate',
      desc: '',
      args: [],
    );
  }

  /// `Card has expired`
  String get cardExpired {
    return Intl.message(
      'Card has expired',
      name: 'cardExpired',
      desc: '',
      args: [],
    );
  }

  /// `Select Country`
  String get selectCountry {
    return Intl.message(
      'Select Country',
      name: 'selectCountry',
      desc: '',
      args: [],
    );
  }

  /// `Purchase Price`
  String get purchasePrice {
    return Intl.message(
      'Purchase Price',
      name: 'purchasePrice',
      desc: '',
      args: [],
    );
  }

  /// `/sqft`
  String get perSqft {
    return Intl.message(
      '/sqft',
      name: 'perSqft',
      desc: '',
      args: [],
    );
  }

  /// `53 people have invested in the last day!`
  String get peopleInvested {
    return Intl.message(
      '53 people have invested in the last day!',
      name: 'peopleInvested',
      desc: '',
      args: [],
    );
  }

  /// `How it works`
  String get howItWorks {
    return Intl.message(
      'How it works',
      name: 'howItWorks',
      desc: '',
      args: [],
    );
  }

  /// `Invest in a share of this property`
  String get investShare {
    return Intl.message(
      'Invest in a share of this property',
      name: 'investShare',
      desc: '',
      args: [],
    );
  }

  /// `View ownership documents`
  String get viewDocuments {
    return Intl.message(
      'View ownership documents',
      name: 'viewDocuments',
      desc: '',
      args: [],
    );
  }

  /// `Earn monthly rental income`
  String get monthlyIncome {
    return Intl.message(
      'Earn monthly rental income',
      name: 'monthlyIncome',
      desc: '',
      args: [],
    );
  }

  /// `We manage everything for you`
  String get managedForYou {
    return Intl.message(
      'We manage everything for you',
      name: 'managedForYou',
      desc: '',
      args: [],
    );
  }

  /// `Watch your investment grow`
  String get investmentGrowth {
    return Intl.message(
      'Watch your investment grow',
      name: 'investmentGrowth',
      desc: '',
      args: [],
    );
  }

  /// `Gain from value appreciation`
  String get valueAppreciation {
    return Intl.message(
      'Gain from value appreciation',
      name: 'valueAppreciation',
      desc: '',
      args: [],
    );
  }

  /// `Investment Strategy`
  String get investmentStrategy {
    return Intl.message(
      'Investment Strategy',
      name: 'investmentStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Capital Growth`
  String get capitalGrowth {
    return Intl.message(
      'Capital Growth',
      name: 'capitalGrowth',
      desc: '',
      args: [],
    );
  }

  /// `High appreciation potential due to market trends, upcoming infrastructure, or prime locations.`
  String get capitalGrowthDesc {
    return Intl.message(
      'High appreciation potential due to market trends, upcoming infrastructure, or prime locations.',
      name: 'capitalGrowthDesc',
      desc: '',
      args: [],
    );
  }

  /// `High rental occupancy`
  String get highOccupancy {
    return Intl.message(
      'High rental occupancy',
      name: 'highOccupancy',
      desc: '',
      args: [],
    );
  }

  /// `Typical occupancy in this building is over 95%.`
  String get occupancyDesc {
    return Intl.message(
      'Typical occupancy in this building is over 95%.',
      name: 'occupancyDesc',
      desc: '',
      args: [],
    );
  }

  /// `High-End Amenities`
  String get highEndAmenities {
    return Intl.message(
      'High-End Amenities',
      name: 'highEndAmenities',
      desc: '',
      args: [],
    );
  }

  /// `Premium amenities attract long-term tenants and higher rent yields.`
  String get amenitiesDesc {
    return Intl.message(
      'Premium amenities attract long-term tenants and higher rent yields.',
      name: 'amenitiesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Learn more about investment strategy`
  String get learnInvestmentStrategy {
    return Intl.message(
      'Learn more about investment strategy',
      name: 'learnInvestmentStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Investment Calculator`
  String get investmentCalculator {
    return Intl.message(
      'Investment Calculator',
      name: 'investmentCalculator',
      desc: '',
      args: [],
    );
  }

  /// `Projected Value in 5 Years`
  String get projectedValue {
    return Intl.message(
      'Projected Value in 5 Years',
      name: 'projectedValue',
      desc: '',
      args: [],
    );
  }

  /// `Annual Income`
  String get annualIncome {
    return Intl.message(
      'Annual Income',
      name: 'annualIncome',
      desc: '',
      args: [],
    );
  }

  /// `Most Popular`
  String get mostPopular {
    return Intl.message(
      'Most Popular',
      name: 'mostPopular',
      desc: '',
      args: [],
    );
  }

  /// `Why Invest in Egypt?`
  String get whyInvestInEgypt {
    return Intl.message(
      'Why Invest in Egypt?',
      name: 'whyInvestInEgypt',
      desc: '',
      args: [],
    );
  }

  /// `Egypt’s real-estate sector is outperforming global trends`
  String get egyptOutperforming {
    return Intl.message(
      'Egypt’s real-estate sector is outperforming global trends',
      name: 'egyptOutperforming',
      desc: '',
      args: [],
    );
  }

  /// `Global Average`
  String get globalAverage {
    return Intl.message(
      'Global Average',
      name: 'globalAverage',
      desc: '',
      args: [],
    );
  }

  /// `Egypt Average`
  String get egyptAverage {
    return Intl.message(
      'Egypt Average',
      name: 'egyptAverage',
      desc: '',
      args: [],
    );
  }

  /// `View global breakdown`
  String get viewGlobalBreakdown {
    return Intl.message(
      'View global breakdown',
      name: 'viewGlobalBreakdown',
      desc: '',
      args: [],
    );
  }

  /// `Leasing Strategy`
  String get leasingStrategy {
    return Intl.message(
      'Leasing Strategy',
      name: 'leasingStrategy',
      desc: '',
      args: [],
    );
  }

  /// `This strategy focuses on generating stable rental income through long-term leases with tenants.`
  String get leasingStrategyDesc {
    return Intl.message(
      'This strategy focuses on generating stable rental income through long-term leases with tenants.',
      name: 'leasingStrategyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Property manager to be assigned`
  String get propertyManager {
    return Intl.message(
      'Property manager to be assigned',
      name: 'propertyManager',
      desc: '',
      args: [],
    );
  }

  /// `Property Status`
  String get propertyStatus {
    return Intl.message(
      'Property Status',
      name: 'propertyStatus',
      desc: '',
      args: [],
    );
  }

  /// `Ready for rent`
  String get readyForRent {
    return Intl.message(
      'Ready for rent',
      name: 'readyForRent',
      desc: '',
      args: [],
    );
  }

  /// `This property is currently vacant.`
  String get currentlyVacant {
    return Intl.message(
      'This property is currently vacant.',
      name: 'currentlyVacant',
      desc: '',
      args: [],
    );
  }

  /// `Expected gross annual rent`
  String get expectedGrossRent {
    return Intl.message(
      'Expected gross annual rent',
      name: 'expectedGrossRent',
      desc: '',
      args: [],
    );
  }

  /// `DIVIDO has paid 33M+ in rent`
  String get rentPaid {
    return Intl.message(
      'DIVIDO has paid 33M+ in rent',
      name: 'rentPaid',
      desc: '',
      args: [],
    );
  }

  /// `DIVIDO Rent Guarantee`
  String get rentGuarantee {
    return Intl.message(
      'DIVIDO Rent Guarantee',
      name: 'rentGuarantee',
      desc: '',
      args: [],
    );
  }

  /// `First Rent Payout: Guaranteed by July 31, 2025`
  String get firstRentPayout {
    return Intl.message(
      'First Rent Payout: Guaranteed by July 31, 2025',
      name: 'firstRentPayout',
      desc: '',
      args: [],
    );
  }

  /// `We expect the first rent payment by June 30, 2025, with a guaranteed payout no later than July 31, 2025.`
  String get firstRentEstimate {
    return Intl.message(
      'We expect the first rent payment by June 30, 2025, with a guaranteed payout no later than July 31, 2025.',
      name: 'firstRentEstimate',
      desc: '',
      args: [],
    );
  }

  /// `Financial Breakdown`
  String get financialBreakdown {
    return Intl.message(
      'Financial Breakdown',
      name: 'financialBreakdown',
      desc: '',
      args: [],
    );
  }

  /// `Acquisition Price`
  String get acquisitionPrice {
    return Intl.message(
      'Acquisition Price',
      name: 'acquisitionPrice',
      desc: '',
      args: [],
    );
  }

  /// `Show breakdown`
  String get showBreakdown {
    return Intl.message(
      'Show breakdown',
      name: 'showBreakdown',
      desc: '',
      args: [],
    );
  }

  /// `Annual Rental Income`
  String get annualRentalIncome {
    return Intl.message(
      'Annual Rental Income',
      name: 'annualRentalIncome',
      desc: '',
      args: [],
    );
  }

  /// `Funding Timeline`
  String get fundingTimeline {
    return Intl.message(
      'Funding Timeline',
      name: 'fundingTimeline',
      desc: '',
      args: [],
    );
  }

  /// `Funding Deadline`
  String get fundingDeadline {
    return Intl.message(
      'Funding Deadline',
      name: 'fundingDeadline',
      desc: '',
      args: [],
    );
  }

  /// `This is a conservative estimate for the closing date of the property funding.`
  String get conservativeEstimate {
    return Intl.message(
      'This is a conservative estimate for the closing date of the property funding.',
      name: 'conservativeEstimate',
      desc: '',
      args: [],
    );
  }

  /// `Share Certificates Issued`
  String get shareCertificates {
    return Intl.message(
      'Share Certificates Issued',
      name: 'shareCertificates',
      desc: '',
      args: [],
    );
  }

  /// `Your property share certificates will be issued 2 weeks after the property is funded.`
  String get certificatesIssuedTime {
    return Intl.message(
      'Your property share certificates will be issued 2 weeks after the property is funded.',
      name: 'certificatesIssuedTime',
      desc: '',
      args: [],
    );
  }

  /// `Exit Options`
  String get exitOptions {
    return Intl.message(
      'Exit Options',
      name: 'exitOptions',
      desc: '',
      args: [],
    );
  }

  /// `Exit Window`
  String get exitWindow {
    return Intl.message(
      'Exit Window',
      name: 'exitWindow',
      desc: '',
      args: [],
    );
  }

  /// `Sell your shares after 1 year via our biannual exit program.`
  String get exitWindowDesc {
    return Intl.message(
      'Sell your shares after 1 year via our biannual exit program.',
      name: 'exitWindowDesc',
      desc: '',
      args: [],
    );
  }

  /// `Full Property Sale`
  String get fullPropertySale {
    return Intl.message(
      'Full Property Sale',
      name: 'fullPropertySale',
      desc: '',
      args: [],
    );
  }

  /// `You’ll receive your payout after the property is sold.`
  String get fullSaleDesc {
    return Intl.message(
      'You’ll receive your payout after the property is sold.',
      name: 'fullSaleDesc',
      desc: '',
      args: [],
    );
  }

  /// `Developer`
  String get developer {
    return Intl.message(
      'Developer',
      name: 'developer',
      desc: '',
      args: [],
    );
  }

  /// `Focused on creating modern, high-quality residential projects in emerging Dubai neighborhoods, with an emphasis on design excellence.`
  String get developerDesc {
    return Intl.message(
      'Focused on creating modern, high-quality residential projects in emerging Dubai neighborhoods, with an emphasis on design excellence.',
      name: 'developerDesc',
      desc: '',
      args: [],
    );
  }

  /// `Documents (4)`
  String get documents {
    return Intl.message(
      'Documents (4)',
      name: 'documents',
      desc: '',
      args: [],
    );
  }

  /// `Have any Questions?`
  String get haveQuestions {
    return Intl.message(
      'Have any Questions?',
      name: 'haveQuestions',
      desc: '',
      args: [],
    );
  }

  /// `Speak to a real estate expert`
  String get speakExpert {
    return Intl.message(
      'Speak to a real estate expert',
      name: 'speakExpert',
      desc: '',
      args: [],
    );
  }

  /// `Contact Us`
  String get contactUs {
    return Intl.message(
      'Contact Us',
      name: 'contactUs',
      desc: '',
      args: [],
    );
  }

  /// `Similar Properties`
  String get similarProperties {
    return Intl.message(
      'Similar Properties',
      name: 'similarProperties',
      desc: '',
      args: [],
    );
  }

  /// `Start Investing`
  String get startInvesting {
    return Intl.message(
      'Start Investing',
      name: 'startInvesting',
      desc: '',
      args: [],
    );
  }

  /// `Virtual Tour`
  String get virtualTour {
    return Intl.message(
      'Virtual Tour',
      name: 'virtualTour',
      desc: '',
      args: [],
    );
  }

  /// `Already have an account?`
  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Properties`
  String get properties {
    return Intl.message(
      'Properties',
      name: 'properties',
      desc: '',
      args: [],
    );
  }

  /// `Added to Wishlist`
  String get addedToWishlist {
    return Intl.message(
      'Added to Wishlist',
      name: 'addedToWishlist',
      desc: '',
      args: [],
    );
  }

  /// `This property has been saved. You can view it anytime in your wishlist`
  String get propertySaved {
    return Intl.message(
      'This property has been saved. You can view it anytime in your wishlist',
      name: 'propertySaved',
      desc: '',
      args: [],
    );
  }

  /// `Swipe up or down\nwith one finger`
  String get swipeUpDown {
    return Intl.message(
      'Swipe up or down\nwith one finger',
      name: 'swipeUpDown',
      desc: '',
      args: [],
    );
  }

  /// `Swipe left or right\nwith one finger`
  String get swipeLeftRight {
    return Intl.message(
      'Swipe left or right\nwith one finger',
      name: 'swipeLeftRight',
      desc: '',
      args: [],
    );
  }

  /// `Pinch in or out with\ntwo fingers`
  String get pinchZoom {
    return Intl.message(
      'Pinch in or out with\ntwo fingers',
      name: 'pinchZoom',
      desc: '',
      args: [],
    );
  }

  /// `MasterCard`
  String get masterCard {
    return Intl.message(
      'MasterCard',
      name: 'masterCard',
      desc: '',
      args: [],
    );
  }

  /// `Our investment strategies`
  String get investmentStrategies {
    return Intl.message(
      'Our investment strategies',
      name: 'investmentStrategies',
      desc: '',
      args: [],
    );
  }

  /// `High Yield`
  String get highYield {
    return Intl.message(
      'High Yield',
      name: 'highYield',
      desc: '',
      args: [],
    );
  }

  /// `Properties offering above-average rental income, designed to maximize cash flow.`
  String get highYieldDesc {
    return Intl.message(
      'Properties offering above-average rental income, designed to maximize cash flow.',
      name: 'highYieldDesc',
      desc: '',
      args: [],
    );
  }

  /// `Balanced`
  String get balanced {
    return Intl.message(
      'Balanced',
      name: 'balanced',
      desc: '',
      args: [],
    );
  }

  /// `A well-rounded approach blending consistent income, strong growth potential, and capital protection.`
  String get balancedDesc {
    return Intl.message(
      'A well-rounded approach blending consistent income, strong growth potential, and capital protection.',
      name: 'balancedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Fix n' Flip`
  String get fixNFlip {
    return Intl.message(
      'Fix n\' Flip',
      name: 'fixNFlip',
      desc: '',
      args: [],
    );
  }

  /// `Buy undervalued properties, renovate, and resell for short-term profit at a higher market price.`
  String get fixNFlipDesc {
    return Intl.message(
      'Buy undervalued properties, renovate, and resell for short-term profit at a higher market price.',
      name: 'fixNFlipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Okay`
  String get okay {
    return Intl.message(
      'Okay',
      name: 'okay',
      desc: '',
      args: [],
    );
  }

  /// `Congratulations!`
  String get congratulations {
    return Intl.message(
      'Congratulations!',
      name: 'congratulations',
      desc: '',
      args: [],
    );
  }

  /// `Your investment has been placed successfully.\nYou can now track its performance.`
  String get investmentPlaced {
    return Intl.message(
      'Your investment has been placed successfully.\nYou can now track its performance.',
      name: 'investmentPlaced',
      desc: '',
      args: [],
    );
  }

  /// `Your transaction will be completed in ~4 days`
  String get transactionCompleteTime {
    return Intl.message(
      'Your transaction will be completed in ~4 days',
      name: 'transactionCompleteTime',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get amount {
    return Intl.message(
      'Amount',
      name: 'amount',
      desc: '',
      args: [],
    );
  }

  /// `Divido Property`
  String get dividoProperty {
    return Intl.message(
      'Divido Property',
      name: 'dividoProperty',
      desc: '',
      args: [],
    );
  }

  /// `Error sharing image`
  String get errorSharingImage {
    return Intl.message(
      'Error sharing image',
      name: 'errorSharingImage',
      desc: '',
      args: [],
    );
  }

  /// `Error sharing image:`
  String get errorSharingImageMsg {
    return Intl.message(
      'Error sharing image:',
      name: 'errorSharingImageMsg',
      desc: '',
      args: [],
    );
  }

  /// `Add Bookmark`
  String get addBookmark {
    return Intl.message(
      'Add Bookmark',
      name: 'addBookmark',
      desc: '',
      args: [],
    );
  }

  /// `Add to Reading List`
  String get addToReadingList {
    return Intl.message(
      'Add to Reading List',
      name: 'addToReadingList',
      desc: '',
      args: [],
    );
  }

  /// `First Rent Payout`
  String get firstRentPayouttext {
    return Intl.message(
      'First Rent Payout',
      name: 'firstRentPayouttext',
      desc: '',
      args: [],
    );
  }

  /// `Guaranteed by July 31, 2025`
  String get guaranteedDate {
    return Intl.message(
      'Guaranteed by July 31, 2025',
      name: 'guaranteedDate',
      desc: '',
      args: [],
    );
  }

  /// `This is an estimate for the 1st year of ownership.`
  String get estimateInfo {
    return Intl.message(
      'This is an estimate for the 1st year of ownership.',
      name: 'estimateInfo',
      desc: '',
      args: [],
    );
  }

  /// `Net income`
  String get netIncome {
    return Intl.message(
      'Net income',
      name: 'netIncome',
      desc: '',
      args: [],
    );
  }

  /// `Maintenance`
  String get maintenance {
    return Intl.message(
      'Maintenance',
      name: 'maintenance',
      desc: '',
      args: [],
    );
  }

  /// `Service charges`
  String get serviceCharges {
    return Intl.message(
      'Service charges',
      name: 'serviceCharges',
      desc: '',
      args: [],
    );
  }

  /// `Gross rent`
  String get grossRent {
    return Intl.message(
      'Gross rent',
      name: 'grossRent',
      desc: '',
      args: [],
    );
  }

  /// `Includes Divido’s 1.5% service fee`
  String get serviceFeeNote {
    return Intl.message(
      'Includes Divido’s 1.5% service fee',
      name: 'serviceFeeNote',
      desc: '',
      args: [],
    );
  }

  /// `Explore exit options`
  String get exploreExitOptions {
    return Intl.message(
      'Explore exit options',
      name: 'exploreExitOptions',
      desc: '',
      args: [],
    );
  }

  /// `Annual Appreciation`
  String get annualAppreciation {
    return Intl.message(
      'Annual Appreciation',
      name: 'annualAppreciation',
      desc: '',
      args: [],
    );
  }

  /// `Hide breakdown`
  String get hideBreakdown {
    return Intl.message(
      'Hide breakdown',
      name: 'hideBreakdown',
      desc: '',
      args: [],
    );
  }

  /// `View Properties`
  String get viewProperties {
    return Intl.message(
      'View Properties',
      name: 'viewProperties',
      desc: '',
      args: [],
    );
  }

  /// `Your investment has been placed successfully.\nYou can now track its performance.`
  String get investmentPlacedMessage {
    return Intl.message(
      'Your investment has been placed successfully.\nYou can now track its performance.',
      name: 'investmentPlacedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Map`
  String get map {
    return Intl.message(
      'Map',
      name: 'map',
      desc: '',
      args: [],
    );
  }

  /// `View Your Investments`
  String get viewYourInvestments {
    return Intl.message(
      'View Your Investments',
      name: 'viewYourInvestments',
      desc: '',
      args: [],
    );
  }

  /// `Go Back`
  String get goBack {
    return Intl.message(
      'Go Back',
      name: 'goBack',
      desc: '',
      args: [],
    );
  }

  /// `Appreciation`
  String get appreciation {
    return Intl.message(
      'Appreciation',
      name: 'appreciation',
      desc: '',
      args: [],
    );
  }

  /// `Remove`
  String get remove {
    return Intl.message(
      'Remove',
      name: 'remove',
      desc: '',
      args: [],
    );
  }

  /// `1 Bed in Al Ghozlan, The Greens (2-206)`
  String get propertyDescription {
    return Intl.message(
      '1 Bed in Al Ghozlan, The Greens (2-206)',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  /// `Invest EGP 5,000 or more to unlock`
  String get investToUnlock {
    return Intl.message(
      'Invest EGP 5,000 or more to unlock',
      name: 'investToUnlock',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total {
    return Intl.message(
      'Total',
      name: 'total',
      desc: '',
      args: [],
    );
  }

  /// `How much would you like to invest?`
  String get investmentPrompt {
    return Intl.message(
      'How much would you like to invest?',
      name: 'investmentPrompt',
      desc: '',
      args: [],
    );
  }

  /// `Key Risks`
  String get keyRisks {
    return Intl.message(
      'Key Risks',
      name: 'keyRisks',
      desc: '',
      args: [],
    );
  }

  /// `Payment Terms`
  String get paymentTerms {
    return Intl.message(
      'Payment Terms',
      name: 'paymentTerms',
      desc: '',
      args: [],
    );
  }

  /// `Key Facts`
  String get keyFacts {
    return Intl.message(
      'Key Facts',
      name: 'keyFacts',
      desc: '',
      args: [],
    );
  }

  /// `By confirming your investment, you agree to our`
  String get confirmAgreement {
    return Intl.message(
      'By confirming your investment, you agree to our',
      name: 'confirmAgreement',
      desc: '',
      args: [],
    );
  }

  /// `I Agree`
  String get iAgree {
    return Intl.message(
      'I Agree',
      name: 'iAgree',
      desc: '',
      args: [],
    );
  }

  /// `Your investment is made in individual properties, each performing independently based on market conditions. This is not a collective or managed investment.`
  String get investmentNote {
    return Intl.message(
      'Your investment is made in individual properties, each performing independently based on market conditions. This is not a collective or managed investment.',
      name: 'investmentNote',
      desc: '',
      args: [],
    );
  }

  /// `Total Rent Received`
  String get totalRentReceived {
    return Intl.message(
      'Total Rent Received',
      name: 'totalRentReceived',
      desc: '',
      args: [],
    );
  }

  /// `Last Payment (28th Jun 25)`
  String get lastPayment {
    return Intl.message(
      'Last Payment (28th Jun 25)',
      name: 'lastPayment',
      desc: '',
      args: [],
    );
  }

  /// `Next Expected Payment`
  String get nextExpectedPayment {
    return Intl.message(
      'Next Expected Payment',
      name: 'nextExpectedPayment',
      desc: '',
      args: [],
    );
  }

  /// `Active`
  String get statusActive {
    return Intl.message(
      'Active',
      name: 'statusActive',
      desc: '',
      args: [],
    );
  }

  /// `Pending`
  String get statusPending {
    return Intl.message(
      'Pending',
      name: 'statusPending',
      desc: '',
      args: [],
    );
  }

  /// `Likely range`
  String get likelyRange {
    return Intl.message(
      'Likely range',
      name: 'likelyRange',
      desc: '',
      args: [],
    );
  }

  /// `Projection`
  String get projection {
    return Intl.message(
      'Projection',
      name: 'projection',
      desc: '',
      args: [],
    );
  }

  /// `Portfolio Value`
  String get portfolioValue {
    return Intl.message(
      'Portfolio Value',
      name: 'portfolioValue',
      desc: '',
      args: [],
    );
  }

  /// `Properties Owned`
  String get propertiesOwned {
    return Intl.message(
      'Properties Owned',
      name: 'propertiesOwned',
      desc: '',
      args: [],
    );
  }

  /// `Occupancy Rate`
  String get occupancyRate {
    return Intl.message(
      'Occupancy Rate',
      name: 'occupancyRate',
      desc: '',
      args: [],
    );
  }

  /// `Total Appreciation`
  String get totalAppreciation {
    return Intl.message(
      'Total Appreciation',
      name: 'totalAppreciation',
      desc: '',
      args: [],
    );
  }

  /// `Rental Payouts`
  String get rentalPayouts {
    return Intl.message(
      'Rental Payouts',
      name: 'rentalPayouts',
      desc: '',
      args: [],
    );
  }

  /// `My Investments`
  String get myInvestments {
    return Intl.message(
      'My Investments',
      name: 'myInvestments',
      desc: '',
      args: [],
    );
  }

  /// `View Property Details`
  String get viewPropertyDetails {
    return Intl.message(
      'View Property Details',
      name: 'viewPropertyDetails',
      desc: '',
      args: [],
    );
  }

  /// `Property price`
  String get propertyPrice {
    return Intl.message(
      'Property price',
      name: 'propertyPrice',
      desc: '',
      args: [],
    );
  }

  /// `Your Earnings Over Time`
  String get earningsOverTime {
    return Intl.message(
      'Your Earnings Over Time',
      name: 'earningsOverTime',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Deposits`
  String get monthlyDeposits {
    return Intl.message(
      'Monthly Deposits',
      name: 'monthlyDeposits',
      desc: '',
      args: [],
    );
  }

  /// `Projected Portfolio After 5 Years`
  String get portfolioAfter5Years {
    return Intl.message(
      'Projected Portfolio After 5 Years',
      name: 'portfolioAfter5Years',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Income After 5 Years`
  String get monthlyIncomeAfter5Years {
    return Intl.message(
      'Monthly Income After 5 Years',
      name: 'monthlyIncomeAfter5Years',
      desc: '',
      args: [],
    );
  }

  /// `This chart includes monthly deposits, reinvested rental income, and a 30% property value increase every 5 years.`
  String get chartNote {
    return Intl.message(
      'This chart includes monthly deposits, reinvested rental income, and a 30% property value increase every 5 years.',
      name: 'chartNote',
      desc: '',
      args: [],
    );
  }

  /// `This calculator shows estimated future values based on adjustable inputs. It's for illustration only and not a guarantee of future results.`
  String get calculatorNote {
    return Intl.message(
      'This calculator shows estimated future values based on adjustable inputs. It\'s for illustration only and not a guarantee of future results.',
      name: 'calculatorNote',
      desc: '',
      args: [],
    );
  }

  /// `My Properties`
  String get myProperties {
    return Intl.message(
      'My Properties',
      name: 'myProperties',
      desc: '',
      args: [],
    );
  }

  /// `See All`
  String get seeAll {
    return Intl.message(
      'See All',
      name: 'seeAll',
      desc: '',
      args: [],
    );
  }

  /// `Invested Amount`
  String get investedAmount {
    return Intl.message(
      'Invested Amount',
      name: 'investedAmount',
      desc: '',
      args: [],
    );
  }

  /// `Current Investment Value`
  String get currentInvestmentValue {
    return Intl.message(
      'Current Investment Value',
      name: 'currentInvestmentValue',
      desc: '',
      args: [],
    );
  }

  /// `Ownership Share`
  String get ownershipShare {
    return Intl.message(
      'Ownership Share',
      name: 'ownershipShare',
      desc: '',
      args: [],
    );
  }

  /// `Expected Net Rental Yield`
  String get expectedNetRentalYield {
    return Intl.message(
      'Expected Net Rental Yield',
      name: 'expectedNetRentalYield',
      desc: '',
      args: [],
    );
  }

  /// `Profit distributions are lower this month due to decreased bookings in May.`
  String get profitNote {
    return Intl.message(
      'Profit distributions are lower this month due to decreased bookings in May.',
      name: 'profitNote',
      desc: '',
      args: [],
    );
  }

  /// `Kickstart Your Investment Journey`
  String get kickstartInvestment {
    return Intl.message(
      'Kickstart Your Investment Journey',
      name: 'kickstartInvestment',
      desc: '',
      args: [],
    );
  }

  /// `Start with your first investment to activate your dashboard.`
  String get firstInvestmentPrompt {
    return Intl.message(
      'Start with your first investment to activate your dashboard.',
      name: 'firstInvestmentPrompt',
      desc: '',
      args: [],
    );
  }

  /// `Let’s help you start investing`
  String get startInvestingtohelp {
    return Intl.message(
      'Let’s help you start investing',
      name: 'startInvestingtohelp',
      desc: '',
      args: [],
    );
  }

  /// `Get started`
  String get getStarted {
    return Intl.message(
      'Get started',
      name: 'getStarted',
      desc: '',
      args: [],
    );
  }

  /// `Your investment has been spread across multiple properties. You can customize it anytime.`
  String get diversificationNote {
    return Intl.message(
      'Your investment has been spread across multiple properties. You can customize it anytime.',
      name: 'diversificationNote',
      desc: '',
      args: [],
    );
  }

  /// `Bronze Level`
  String get bronzeLevel {
    return Intl.message(
      'Bronze Level',
      name: 'bronzeLevel',
      desc: '',
      args: [],
    );
  }

  /// `Current Valuation`
  String get currentValuation {
    return Intl.message(
      'Current Valuation',
      name: 'currentValuation',
      desc: '',
      args: [],
    );
  }

  /// `Total Rent Paid`
  String get totalRentPaid {
    return Intl.message(
      'Total Rent Paid',
      name: 'totalRentPaid',
      desc: '',
      args: [],
    );
  }

  /// `Current Rental Income`
  String get currentRentalIncome {
    return Intl.message(
      'Current Rental Income',
      name: 'currentRentalIncome',
      desc: '',
      args: [],
    );
  }

  /// `Monthly Income`
  String get monthlyIncomee {
    return Intl.message(
      'Monthly Income',
      name: 'monthlyIncomee',
      desc: '',
      args: [],
    );
  }

  /// `Total Rental Income`
  String get totalRentalIncome {
    return Intl.message(
      'Total Rental Income',
      name: 'totalRentalIncome',
      desc: '',
      args: [],
    );
  }

  /// `Investment Amount`
  String get investmentAmount {
    return Intl.message(
      'Investment Amount',
      name: 'investmentAmount',
      desc: '',
      args: [],
    );
  }

  /// `and`
  String get and {
    return Intl.message(
      'and',
      name: 'and',
      desc: '',
      args: [],
    );
  }

  /// `Default`
  String get defaultText {
    return Intl.message(
      'Default',
      name: 'defaultText',
      desc: '',
      args: [],
    );
  }

  /// `Referrals`
  String get referrals {
    return Intl.message(
      'Referrals',
      name: 'referrals',
      desc: '',
      args: [],
    );
  }

  /// `Rewards Earned`
  String get rewardsEarned {
    return Intl.message(
      'Rewards Earned',
      name: 'rewardsEarned',
      desc: '',
      args: [],
    );
  }

  /// `Cashback`
  String get cashback {
    return Intl.message(
      'Cashback',
      name: 'cashback',
      desc: '',
      args: [],
    );
  }

  /// `Promotions`
  String get promotions {
    return Intl.message(
      'Promotions',
      name: 'promotions',
      desc: '',
      args: [],
    );
  }

  /// `Bronze`
  String get bronze {
    return Intl.message(
      'Bronze',
      name: 'bronze',
      desc: '',
      args: [],
    );
  }

  /// `Silver`
  String get silver {
    return Intl.message(
      'Silver',
      name: 'silver',
      desc: '',
      args: [],
    );
  }

  /// `Share Link`
  String get shareLink {
    return Intl.message(
      'Share Link',
      name: 'shareLink',
      desc: '',
      args: [],
    );
  }

  /// `Your Referral Stats`
  String get yourReferralStats {
    return Intl.message(
      'Your Referral Stats',
      name: 'yourReferralStats',
      desc: '',
      args: [],
    );
  }

  /// `Invite a Friend`
  String get inviteAFriendTitle {
    return Intl.message(
      'Invite a Friend',
      name: 'inviteAFriendTitle',
      desc: '',
      args: [],
    );
  }

  /// `Share your invite link below.`
  String get inviteAFriendDesc {
    return Intl.message(
      'Share your invite link below.',
      name: 'inviteAFriendDesc',
      desc: '',
      args: [],
    );
  }

  /// `They get 150 EGP`
  String get theyGet150Title {
    return Intl.message(
      'They get 150 EGP',
      name: 'theyGet150Title',
      desc: '',
      args: [],
    );
  }

  /// `When they sign up and complete onboarding.`
  String get theyGet150Desc {
    return Intl.message(
      'When they sign up and complete onboarding.',
      name: 'theyGet150Desc',
      desc: '',
      args: [],
    );
  }

  /// `You get 150 EGP`
  String get youGet150Title {
    return Intl.message(
      'You get 150 EGP',
      name: 'youGet150Title',
      desc: '',
      args: [],
    );
  }

  /// `When they invest 2,000 EGP or more.`
  String get youGet150Desc {
    return Intl.message(
      'When they invest 2,000 EGP or more.',
      name: 'youGet150Desc',
      desc: '',
      args: [],
    );
  }

  /// `You’ll receive your bonus after the investment is funded and completed.`
  String get bonusNote {
    return Intl.message(
      'You’ll receive your bonus after the investment is funded and completed.',
      name: 'bonusNote',
      desc: '',
      args: [],
    );
  }

  /// `Friends Joined`
  String get friendsJoined {
    return Intl.message(
      'Friends Joined',
      name: 'friendsJoined',
      desc: '',
      args: [],
    );
  }

  /// `Friends Invested`
  String get friendsInvested {
    return Intl.message(
      'Friends Invested',
      name: 'friendsInvested',
      desc: '',
      args: [],
    );
  }

  /// `Refer & Earn`
  String get referAndEarn {
    return Intl.message(
      'Refer & Earn',
      name: 'referAndEarn',
      desc: '',
      args: [],
    );
  }

  /// `Invite a friend and you’ll both earn 150 EGP when they invest 2,000 EGP or more.`
  String get referAndEarnDesc {
    return Intl.message(
      'Invite a friend and you’ll both earn 150 EGP when they invest 2,000 EGP or more.',
      name: 'referAndEarnDesc',
      desc: '',
      args: [],
    );
  }

  /// `invested`
  String get invested {
    return Intl.message(
      'invested',
      name: 'invested',
      desc: '',
      args: [],
    );
  }

  /// `EGP 10 Referral Bonus`
  String get referralBonus {
    return Intl.message(
      'EGP 10 Referral Bonus',
      name: 'referralBonus',
      desc: '',
      args: [],
    );
  }

  /// `0.5% Cashback`
  String get cashbackRate {
    return Intl.message(
      '0.5% Cashback',
      name: 'cashbackRate',
      desc: '',
      args: [],
    );
  }

  /// `Basic support access`
  String get supportAccess {
    return Intl.message(
      'Basic support access',
      name: 'supportAccess',
      desc: '',
      args: [],
    );
  }

  /// `Gold`
  String get gold {
    return Intl.message(
      'Gold',
      name: 'gold',
      desc: '',
      args: [],
    );
  }

  /// `Locked`
  String get locked {
    return Intl.message(
      'Locked',
      name: 'locked',
      desc: '',
      args: [],
    );
  }

  // skipped getter for the 'current' key

  /// `0.00 EGP invested`
  String get zeroInvested {
    return Intl.message(
      '0.00 EGP invested',
      name: 'zeroInvested',
      desc: '',
      args: [],
    );
  }

  /// `999 EGP invested`
  String get nineNineNineInvested {
    return Intl.message(
      '999 EGP invested',
      name: 'nineNineNineInvested',
      desc: '',
      args: [],
    );
  }

  /// `Security & Privacy`
  String get securityPrivacy {
    return Intl.message(
      'Security & Privacy',
      name: 'securityPrivacy',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message(
      'Settings',
      name: 'settings',
      desc: '',
      args: [],
    );
  }

  /// `Learn with Divido`
  String get learnWithDivido {
    return Intl.message(
      'Learn with Divido',
      name: 'learnWithDivido',
      desc: '',
      args: [],
    );
  }

  /// `{completed} of {total} lessons completed`
  String lessonsCompletedProgress(int completed, int total) {
    return Intl.message(
      '$completed of $total lessons completed',
      name: 'lessonsCompletedProgress',
      desc: '',
      args: [completed, total],
    );
  }

  /// `Saved Properties`
  String get savedProperties {
    return Intl.message(
      'Saved Properties',
      name: 'savedProperties',
      desc: '',
      args: [],
    );
  }

  /// `My Account`
  String get myAccount {
    return Intl.message(
      'My Account',
      name: 'myAccount',
      desc: '',
      args: [],
    );
  }

  /// `Send us a message`
  String get sendUsMessage {
    return Intl.message(
      'Send us a message',
      name: 'sendUsMessage',
      desc: '',
      args: [],
    );
  }

  /// `Need help updating information?`
  String get needHelpUpdatingInfo {
    return Intl.message(
      'Need help updating information?',
      name: 'needHelpUpdatingInfo',
      desc: '',
      args: [],
    );
  }

  /// `Delete Your Account?`
  String get deleteAccount {
    return Intl.message(
      'Delete Your Account?',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `This will permanently remove your account data.`
  String get deleteAccountWarning {
    return Intl.message(
      'This will permanently remove your account data.',
      name: 'deleteAccountWarning',
      desc: '',
      args: [],
    );
  }

  /// `This action cannot be undone.`
  String get deleteAccountConfirm {
    return Intl.message(
      'This action cannot be undone.',
      name: 'deleteAccountConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Keep My Account`
  String get keepMyAccount {
    return Intl.message(
      'Keep My Account',
      name: 'keepMyAccount',
      desc: '',
      args: [],
    );
  }

  /// `Delete My Account`
  String get deleteMyAccount {
    return Intl.message(
      'Delete My Account',
      name: 'deleteMyAccount',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Version`
  String get version {
    return Intl.message(
      'Version',
      name: 'version',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get update {
    return Intl.message(
      'Update',
      name: 'update',
      desc: '',
      args: [],
    );
  }

  /// `Lessons Completed`
  String get lessonsCompleted {
    return Intl.message(
      'Lessons Completed',
      name: 'lessonsCompleted',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get language {
    return Intl.message(
      'Language',
      name: 'language',
      desc: '',
      args: [],
    );
  }

  /// `Currency`
  String get currency {
    return Intl.message(
      'Currency',
      name: 'currency',
      desc: '',
      args: [],
    );
  }

  /// `Enable Push Notifications`
  String get enablePushNotifications {
    return Intl.message(
      'Enable Push Notifications',
      name: 'enablePushNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Enable push notifications to stay updated on your investments in real time.`
  String get enablePushNotificationsDesc {
    return Intl.message(
      'Enable push notifications to stay updated on your investments in real time.',
      name: 'enablePushNotificationsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Learn`
  String get learn {
    return Intl.message(
      'Learn',
      name: 'learn',
      desc: '',
      args: [],
    );
  }

  /// `Stories`
  String get stories {
    return Intl.message(
      'Stories',
      name: 'stories',
      desc: '',
      args: [],
    );
  }

  /// `Insights`
  String get insights {
    return Intl.message(
      'Insights',
      name: 'insights',
      desc: '',
      args: [],
    );
  }

  /// `Divido’s Voices`
  String get dividoVoices {
    return Intl.message(
      'Divido’s Voices',
      name: 'dividoVoices',
      desc: '',
      args: [],
    );
  }

  /// `See how others reached their goals.`
  String get seeOthersGoals {
    return Intl.message(
      'See how others reached their goals.',
      name: 'seeOthersGoals',
      desc: '',
      args: [],
    );
  }

  /// `Select Your Currency`
  String get selectCurrency {
    return Intl.message(
      'Select Your Currency',
      name: 'selectCurrency',
      desc: '',
      args: [],
    );
  }

  /// `Preferences`
  String get preferences {
    return Intl.message(
      'Preferences',
      name: 'preferences',
      desc: '',
      args: [],
    );
  }

  /// `Occupation`
  String get occupation {
    return Intl.message(
      'Occupation',
      name: 'occupation',
      desc: '',
      args: [],
    );
  }

  /// `I’m Employed`
  String get employe {
    return Intl.message(
      'I’m Employed',
      name: 'employe',
      desc: '',
      args: [],
    );
  }

  /// `Mobile number`
  String get mobileNumber {
    return Intl.message(
      'Mobile number',
      name: 'mobileNumber',
      desc: '',
      args: [],
    );
  }

  /// `Email address`
  String get emailAddress {
    return Intl.message(
      'Email address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `Deactivate Account`
  String get deactivateAccount {
    return Intl.message(
      'Deactivate Account',
      name: 'deactivateAccount',
      desc: '',
      args: [],
    );
  }

  /// `Profile Details`
  String get profileDetails {
    return Intl.message(
      'Profile Details',
      name: 'profileDetails',
      desc: '',
      args: [],
    );
  }

  /// `Egyptian Pound`
  String get egyptianPound {
    return Intl.message(
      'Egyptian Pound',
      name: 'egyptianPound',
      desc: '',
      args: [],
    );
  }

  /// `Saudi Riyal`
  String get saudiRiyal {
    return Intl.message(
      'Saudi Riyal',
      name: 'saudiRiyal',
      desc: '',
      args: [],
    );
  }

  /// `US Dollar`
  String get usDollar {
    return Intl.message(
      'US Dollar',
      name: 'usDollar',
      desc: '',
      args: [],
    );
  }

  /// `UAE Dirham`
  String get uaeDirham {
    return Intl.message(
      'UAE Dirham',
      name: 'uaeDirham',
      desc: '',
      args: [],
    );
  }

  /// `Euro (€)`
  String get euro {
    return Intl.message(
      'Euro (€)',
      name: 'euro',
      desc: '',
      args: [],
    );
  }

  /// `British Pound (£)`
  String get britishPound {
    return Intl.message(
      'British Pound (£)',
      name: 'britishPound',
      desc: '',
      args: [],
    );
  }

  /// `Learn with`
  String get learnWith {
    return Intl.message(
      'Learn with',
      name: 'learnWith',
      desc: '',
      args: [],
    );
  }

  /// `Investment Potential Calculator`
  String get investmentPotentialCalculator {
    return Intl.message(
      'Investment Potential Calculator',
      name: 'investmentPotentialCalculator',
      desc: '',
      args: [],
    );
  }

  /// `About Divido`
  String get aboutDivido {
    return Intl.message(
      'About Divido',
      name: 'aboutDivido',
      desc: '',
      args: [],
    );
  }

  /// `Help & Support`
  String get helpSupport {
    return Intl.message(
      'Help & Support',
      name: 'helpSupport',
      desc: '',
      args: [],
    );
  }

  /// `Refer a friend`
  String get referFriend {
    return Intl.message(
      'Refer a friend',
      name: 'referFriend',
      desc: '',
      args: [],
    );
  }

  /// `Rate Us`
  String get rateUs {
    return Intl.message(
      'Rate Us',
      name: 'rateUs',
      desc: '',
      args: [],
    );
  }

  /// `Feedback survey`
  String get feedbackSurvey {
    return Intl.message(
      'Feedback survey',
      name: 'feedbackSurvey',
      desc: '',
      args: [],
    );
  }

  /// `Intro to Divido`
  String get introToDivido {
    return Intl.message(
      'Intro to Divido',
      name: 'introToDivido',
      desc: '',
      args: [],
    );
  }

  /// `Meet the founders and the story behind Divido`
  String get meetTheFounders {
    return Intl.message(
      'Meet the founders and the story behind Divido',
      name: 'meetTheFounders',
      desc: '',
      args: [],
    );
  }

  /// `How Divido Works`
  String get howDividoWorks {
    return Intl.message(
      'How Divido Works',
      name: 'howDividoWorks',
      desc: '',
      args: [],
    );
  }

  /// `Not Cropped`
  String get notCropped {
    return Intl.message(
      'Not Cropped',
      name: 'notCropped',
      desc: '',
      args: [],
    );
  }

  /// `Not blurry`
  String get notBlurry {
    return Intl.message(
      'Not blurry',
      name: 'notBlurry',
      desc: '',
      args: [],
    );
  }

  /// `No reflections`
  String get noReflections {
    return Intl.message(
      'No reflections',
      name: 'noReflections',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message(
      'or',
      name: 'or',
      desc: '',
      args: [],
    );
  }

  /// `Add New Card`
  String get addNewCard {
    return Intl.message(
      'Add New Card',
      name: 'addNewCard',
      desc: '',
      args: [],
    );
  }

  /// `Add New Bank`
  String get addNewBank {
    return Intl.message(
      'Add New Bank',
      name: 'addNewBank',
      desc: '',
      args: [],
    );
  }

  /// `Total Balance`
  String get totalBalance {
    return Intl.message(
      'Total Balance',
      name: 'totalBalance',
      desc: '',
      args: [],
    );
  }

  /// `Withdrawal Amount`
  String get withdrawalAmount {
    return Intl.message(
      'Withdrawal Amount',
      name: 'withdrawalAmount',
      desc: '',
      args: [],
    );
  }

  /// `Rewards Balance`
  String get rewardsBalance {
    return Intl.message(
      'Rewards Balance',
      name: 'rewardsBalance',
      desc: '',
      args: [],
    );
  }

  /// `Protecting Your Financial Future`
  String get protectingFuture {
    return Intl.message(
      'Protecting Your Financial Future',
      name: 'protectingFuture',
      desc: '',
      args: [],
    );
  }

  /// `We use advanced security protocols to keep your funds safe at all times.`
  String get securityInfo {
    return Intl.message(
      'We use advanced security protocols to keep your funds safe at all times.',
      name: 'securityInfo',
      desc: '',
      args: [],
    );
  }

  /// `Bank CIB`
  String get bankCIB {
    return Intl.message(
      'Bank CIB',
      name: 'bankCIB',
      desc: '',
      args: [],
    );
  }

  /// `My Wallet`
  String get myWallet {
    return Intl.message(
      'My Wallet',
      name: 'myWallet',
      desc: '',
      args: [],
    );
  }

  /// `View All Transactions`
  String get viewAllTransactions {
    return Intl.message(
      'View All Transactions',
      name: 'viewAllTransactions',
      desc: '',
      args: [],
    );
  }

  /// `My Cards`
  String get myCards {
    return Intl.message(
      'My Cards',
      name: 'myCards',
      desc: '',
      args: [],
    );
  }

  /// `Add a card to enable instant deposits from anywhere in the world.`
  String get addCardInfo {
    return Intl.message(
      'Add a card to enable instant deposits from anywhere in the world.',
      name: 'addCardInfo',
      desc: '',
      args: [],
    );
  }

  /// `My Bank Accounts`
  String get myBankAccounts {
    return Intl.message(
      'My Bank Accounts',
      name: 'myBankAccounts',
      desc: '',
      args: [],
    );
  }

  /// `Link a bank account to fund your wallet or withdraw earnings securely.`
  String get addBankInfo {
    return Intl.message(
      'Link a bank account to fund your wallet or withdraw earnings securely.',
      name: 'addBankInfo',
      desc: '',
      args: [],
    );
  }

  /// `Add New Bank Account`
  String get addNewBankAccount {
    return Intl.message(
      'Add New Bank Account',
      name: 'addNewBankAccount',
      desc: '',
      args: [],
    );
  }

  /// `Minimum 100.00EGP`
  String get minimumAmount {
    return Intl.message(
      'Minimum 100.00EGP',
      name: 'minimumAmount',
      desc: '',
      args: [],
    );
  }

  /// `Current`
  String get currents {
    return Intl.message(
      'Current',
      name: 'currents',
      desc: '',
      args: [],
    );
  }

  /// `Choose Card`
  String get chooseCard {
    return Intl.message(
      'Choose Card',
      name: 'chooseCard',
      desc: '',
      args: [],
    );
  }

  /// `This is the amount still open for investment.\nYou can invest any part of it before it's fully funded.`
  String get amountStillOpen {
    return Intl.message(
      'This is the amount still open for investment.\nYou can invest any part of it before it\'s fully funded.',
      name: 'amountStillOpen',
      desc: '',
      args: [],
    );
  }

  /// `Full name is required`
  String get fullNameRequired {
    return Intl.message(
      'Full name is required',
      name: 'fullNameRequired',
      desc: '',
      args: [],
    );
  }

  /// `Email is required`
  String get emailRequired {
    return Intl.message(
      'Email is required',
      name: 'emailRequired',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email`
  String get invalidEmail {
    return Intl.message(
      'Invalid email',
      name: 'invalidEmail',
      desc: '',
      args: [],
    );
  }

  /// `Phone number is required`
  String get phoneNumberRequired {
    return Intl.message(
      'Phone number is required',
      name: 'phoneNumberRequired',
      desc: '',
      args: [],
    );
  }

  /// `Invalid phone number`
  String get invalidPhoneNumber {
    return Intl.message(
      'Invalid phone number',
      name: 'invalidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get passwordRequired {
    return Intl.message(
      'Password is required',
      name: 'passwordRequired',
      desc: '',
      args: [],
    );
  }

  /// `Password does not meet the requirements`
  String get passwordDoesNotMeetRequirements {
    return Intl.message(
      'Password does not meet the requirements',
      name: 'passwordDoesNotMeetRequirements',
      desc: '',
      args: [],
    );
  }

  /// `No saved properties`
  String get noSavedProperties {
    return Intl.message(
      'No saved properties',
      name: 'noSavedProperties',
      desc: '',
      args: [],
    );
  }

  /// `Community Growth`
  String get communityGrowth {
    return Intl.message(
      'Community Growth',
      name: 'communityGrowth',
      desc: '',
      args: [],
    );
  }

  /// `Happy Investors`
  String get happyInvestors {
    return Intl.message(
      'Happy Investors',
      name: 'happyInvestors',
      desc: '',
      args: [],
    );
  }

  /// `Video Testimonials`
  String get videoTestimonials {
    return Intl.message(
      'Video Testimonials',
      name: 'videoTestimonials',
      desc: '',
      args: [],
    );
  }

  /// `Success Stories`
  String get successStories {
    return Intl.message(
      'Success Stories',
      name: 'successStories',
      desc: '',
      args: [],
    );
  }

  /// `Read full story`
  String get readFullStory {
    return Intl.message(
      'Read full story',
      name: 'readFullStory',
      desc: '',
      args: [],
    );
  }

  /// `Real people, real journeys. Learn how others started their property empire.`
  String get realPeopleJourneys {
    return Intl.message(
      'Real people, real journeys. Learn how others started their property empire.',
      name: 'realPeopleJourneys',
      desc: '',
      args: [],
    );
  }

  /// `Success Story`
  String get successStory {
    return Intl.message(
      'Success Story',
      name: 'successStory',
      desc: '',
      args: [],
    );
  }

  /// `Passive Income`
  String get passiveIncome {
    return Intl.message(
      'Passive Income',
      name: 'passiveIncome',
      desc: '',
      args: [],
    );
  }

  /// `Newbie Guide`
  String get newbieGuide {
    return Intl.message(
      'Newbie Guide',
      name: 'newbieGuide',
      desc: '',
      args: [],
    );
  }

  /// `Real Estate`
  String get realEstate {
    return Intl.message(
      'Real Estate',
      name: 'realEstate',
      desc: '',
      args: [],
    );
  }

  /// `Stay ahead with the latest market trends and expert investment strategies.`
  String get stayAhead {
    return Intl.message(
      'Stay ahead with the latest market trends and expert investment strategies.',
      name: 'stayAhead',
      desc: '',
      args: [],
    );
  }

  /// `Featured Analysis`
  String get featuredAnalysis {
    return Intl.message(
      'Featured Analysis',
      name: 'featuredAnalysis',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get viewAll {
    return Intl.message(
      'View All',
      name: 'viewAll',
      desc: '',
      args: [],
    );
  }

  /// `Video Guide`
  String get videoGuide {
    return Intl.message(
      'Video Guide',
      name: 'videoGuide',
      desc: '',
      args: [],
    );
  }

  /// `Market Analysis`
  String get marketAnalysis {
    return Intl.message(
      'Market Analysis',
      name: 'marketAnalysis',
      desc: '',
      args: [],
    );
  }

  /// `Recent Trends`
  String get recentTrends {
    return Intl.message(
      'Recent Trends',
      name: 'recentTrends',
      desc: '',
      args: [],
    );
  }

  /// `Interest Rate Update`
  String get interestRateUpdate {
    return Intl.message(
      'Interest Rate Update',
      name: 'interestRateUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Central banks signal stability. What it means for your portfolio.`
  String get centralBanksSignal {
    return Intl.message(
      'Central banks signal stability. What it means for your portfolio.',
      name: 'centralBanksSignal',
      desc: '',
      args: [],
    );
  }

  /// `READ BRIEF`
  String get readBrief {
    return Intl.message(
      'READ BRIEF',
      name: 'readBrief',
      desc: '',
      args: [],
    );
  }

  /// `Sustainable Assets`
  String get sustainableAssets {
    return Intl.message(
      'Sustainable Assets',
      name: 'sustainableAssets',
      desc: '',
      args: [],
    );
  }

  /// `ESG-compliant buildings are seeing 15% higher rent yields.`
  String get esgBuildings {
    return Intl.message(
      'ESG-compliant buildings are seeing 15% higher rent yields.',
      name: 'esgBuildings',
      desc: '',
      args: [],
    );
  }

  /// `Market News`
  String get marketNews {
    return Intl.message(
      'Market News',
      name: 'marketNews',
      desc: '',
      args: [],
    );
  }

  /// `The Weekly Ledger`
  String get weeklyLedger {
    return Intl.message(
      'The Weekly Ledger',
      name: 'weeklyLedger',
      desc: '',
      args: [],
    );
  }

  /// `Get curated insights delivered directly to your inbox every Monday.`
  String get curatedInsights {
    return Intl.message(
      'Get curated insights delivered directly to your inbox every Monday.',
      name: 'curatedInsights',
      desc: '',
      args: [],
    );
  }

  /// `SUBSCRIBE`
  String get subscribe {
    return Intl.message(
      'SUBSCRIBE',
      name: 'subscribe',
      desc: '',
      args: [],
    );
  }

  /// `Investment Tips`
  String get investmentTips {
    return Intl.message(
      'Investment Tips',
      name: 'investmentTips',
      desc: '',
      args: [],
    );
  }

  /// `Coming Soon`
  String get comingSoon {
    return Intl.message(
      'Coming Soon',
      name: 'comingSoon',
      desc: '',
      args: [],
    );
  }

  /// `This feature is coming soon`
  String get thisFeatureIsComingSoon {
    return Intl.message(
      'This feature is coming soon',
      name: 'thisFeatureIsComingSoon',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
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
