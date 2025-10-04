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
    return Intl.message('Gallery', name: 'gallery', desc: '', args: []);
  }

  /// `Camera`
  String get camera {
    return Intl.message('Camera', name: 'camera', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Trusted by`
  String get trustedBy {
    return Intl.message('Trusted by', name: 'trustedBy', desc: '', args: []);
  }

  /// `Arabic`
  String get arabic {
    return Intl.message('Arabic', name: 'arabic', desc: '', args: []);
  }

  /// `English`
  String get english {
    return Intl.message('English', name: 'english', desc: '', args: []);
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
    return Intl.message('Login', name: 'login', desc: '', args: []);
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
    return Intl.message('Password', name: 'password', desc: '', args: []);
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
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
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
    return Intl.message('Full Name', name: 'fullName', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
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
    return Intl.message('Send Code', name: 'sendCode', desc: '', args: []);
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
    return Intl.message('Resend Code', name: 'resendCode', desc: '', args: []);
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
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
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
    return Intl.message('Verify', name: 'verify', desc: '', args: []);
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
    return Intl.message('Info', name: 'info', desc: '', args: []);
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
    return Intl.message('Agreement', name: 'agreement', desc: '', args: []);
  }

  /// `Date of Birth`
  String get dob {
    return Intl.message('Date of Birth', name: 'dob', desc: '', args: []);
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
    return Intl.message('Skip for Now', name: 'skip', desc: '', args: []);
  }

  /// `Secure`
  String get secure {
    return Intl.message('Secure', name: 'secure', desc: '', args: []);
  }

  /// `Next`
  String get next {
    return Intl.message('Next', name: 'next', desc: '', args: []);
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
    return Intl.message('Employed', name: 'employed', desc: '', args: []);
  }

  /// `Retired`
  String get retired {
    return Intl.message('Retired', name: 'retired', desc: '', args: []);
  }

  /// `Student`
  String get student {
    return Intl.message('Student', name: 'student', desc: '', args: []);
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
    return Intl.message('Your Passport', name: 'passport', desc: '', args: []);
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
    return Intl.message('Capture', name: 'capture', desc: '', args: []);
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
    return Intl.message('Got it', name: 'gotIt', desc: '', args: []);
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
    return Intl.message('I agree to the', name: 'agreeTo', desc: '', args: []);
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

  String get alreadyHaveAccount {
    return Intl.message(
      'Already have an account?',
      name: 'alreadyHaveAccount',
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
    return Intl.message('Start Now', name: 'startNow', desc: '', args: []);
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
    return Intl.message('Continue', name: 'continueText', desc: '', args: []);
  }

  /// `Help`
  String get help {
    return Intl.message('Help', name: 'help', desc: '', args: []);
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `New User`
  String get newUser {
    return Intl.message('New User', name: 'newUser', desc: '', args: []);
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
    return Intl.message('Chat With Us', name: 'chatWithUs', desc: '', args: []);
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
    return Intl.message('Learn More', name: 'learnMore', desc: '', args: []);
  }

  /// `Complete`
  String get complete {
    return Intl.message('Complete', name: 'complete', desc: '', args: []);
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
    return Intl.message('Net Yield', name: 'netYield', desc: '', args: []);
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
    return Intl.message('Investor', name: 'investor', desc: '', args: []);
  }

  /// `Days Left`
  String get daysLeft {
    return Intl.message('Days Left', name: 'daysLeft', desc: '', args: []);
  }

  /// `Invest Now`
  String get investNow {
    return Intl.message('Invest Now', name: 'investNow', desc: '', args: []);
  }

  /// `Available`
  String get available {
    return Intl.message('Available', name: 'available', desc: '', args: []);
  }

  /// `Funded`
  String get funded {
    return Intl.message('Funded', name: 'funded', desc: '', args: []);
  }

  /// `Exited`
  String get exited {
    return Intl.message('Exited', name: 'exited', desc: '', args: []);
  }

  /// `Home`
  String get home {
    return Intl.message('Home', name: 'home', desc: '', args: []);
  }

  /// `Wallet`
  String get wallet {
    return Intl.message('Wallet', name: 'wallet', desc: '', args: []);
  }

  /// `Investments`
  String get investments {
    return Intl.message('Investments', name: 'investments', desc: '', args: []);
  }

  /// `Rewards`
  String get rewards {
    return Intl.message('Rewards', name: 'rewards', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Ready`
  String get ready {
    return Intl.message('Ready', name: 'ready', desc: '', args: []);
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
    return Intl.message('Not Now', name: 'notNow', desc: '', args: []);
  }

  /// `Properties`
  String get properties {
    return Intl.message('Properties', name: 'properties', desc: '', args: []);
  }

  String get notifications {
    return Intl.message(
      'الإشعارات',
      name: 'notifications',
      desc: 'عنوان صفحة الإشعارات',
    );
  }

  String get noNewNotifications {
    return Intl.message(
      'لا توجد إشعارات جديدة',
      name: 'noNewNotifications',
      desc: 'عند عدم وجود إشعارات جديدة',
    );
  }

  String get caughtUp {
    return Intl.message(
      'لقد اطلعت على كل شيء!',
      name: 'caughtUp',
      desc: 'إعلام المستخدم بأنه انتهى من جميع الإشعارات',
    );
  }

  String get letYouKnow {
    return Intl.message(
      'سنعلمك فور وجود أي جديد.',
      name: 'letYouKnow',
      desc: 'وصف يفيد بإعلام المستخدم في حال وجود جديد',
    );
  }

  String get personalInformation {
    return Intl.message(
      'المعلومات الشخصية',
      name: 'personalInformation',
      desc: 'عنوان قسم إدخال المعلومات الشخصية',
    );
  }

  String get seePreviousNotifications {
    return Intl.message(
      'عرض الإشعارات السابقة',
      name: 'seePreviousNotifications',
      desc: 'زر لعرض الإشعارات القديمة',
    );
  }

  String get today {
    return Intl.message(
      'اليوم',
      name: 'today',
      desc: 'عنوان تصنيف الإشعارات لليوم',
    );
  }

  String get yesterday {
    return Intl.message(
      'أمس',
      name: 'yesterday',
      desc: 'عنوان تصنيف الإشعارات ليوم الأمس',
    );
  }

  String get earliest {
    return Intl.message(
      'الأقدم',
      name: 'earliest',
      desc: 'عنوان تصنيف الإشعارات الأقدم',
    );
  }

  String get completeAccountSetup {
    return Intl.message(
      'أكمل إعداد الحساب',
      name: 'completeAccountSetup',
      desc: 'دعوة المستخدم لإكمال إعداد الحساب',
    );
  }

  String get regulationsInfo {
    return Intl.message(
      'تتطلب القوانين منا التحقق من معلوماتك قبل أن تتمكن من الاستثمار',
      name: 'regulationsInfo',
      desc: 'وصف توضيحي متعلق بالتشريعات',
    );
  }

  String get step1 {
    return Intl.message('الخطوة 1', name: 'step1', desc: 'عنوان الخطوة الأولى');
  }

  String get step2 {
    return Intl.message(
      'الخطوة 2',
      name: 'step2',
      desc: 'عنوان الخطوة الثانية',
    );
  }

  String get step3 {
    return Intl.message(
      'الخطوة 3',
      name: 'step3',
      desc: 'عنوان الخطوة الثالثة',
    );
  }

  String get step4 {
    return Intl.message(
      'الخطوة 4',
      name: 'step4',
      desc: 'عنوان الخطوة الرابعة',
    );
  }

  String get accountCreation {
    return Intl.message(
      'إنشاء الحساب',
      name: 'accountCreation',
      desc: 'عنوان لإنشاء الحساب',
    );
  }

  String get doThisLater {
    return Intl.message(
      'تنفيذ ذلك لاحقًا',
      name: 'doThisLater',
      desc: 'زر لتأجيل الإجراء',
    );
  }

  String get myWallet {
    return Intl.message('محفظتي', name: 'myWallet', desc: 'عنوان صفحة المحفظة');
  }

  String get totalBalance {
    return Intl.message(
      'إجمالي الرصيد',
      name: 'totalBalance',
      desc: 'عرض الرصيد الإجمالي في المحفظة',
    );
  }

  String get rewardsBalance {
    return Intl.message(
      'رصيد المكافآت',
      name: 'rewardsBalance',
      desc: 'رصيد المكافآت المتاح',
    );
  }

  String get deposit {
    return Intl.message('إيداع', name: 'deposit', desc: 'زر الإيداع');
  }

  String get withdraw {
    return Intl.message('سحب', name: 'withdraw', desc: 'زر السحب');
  }

  String get protectingFuture {
    return Intl.message(
      'نحمي مستقبلك المالي',
      name: 'protectingFuture',
      desc: 'عنوان حماية المستقبل المالي',
    );
  }

  String get securityInfo {
    return Intl.message(
      'نستخدم بروتوكولات أمان متقدمة للحفاظ على أموالك آمنة في جميع الأوقات.',
      name: 'securityInfo',
      desc: 'وصف حول الأمان المالي',
    );
  }

  String get completed {
    return Intl.message(
      'مكتمل',
      name: 'completed',
      desc: 'حالة العملية مكتملة',
    );
  }

  String get withdrawal {
    return Intl.message(
      'سحب',
      name: 'withdrawal',
      desc: 'عنوان السحب أو العملية',
    );
  }

  String get viewAllTransactions {
    return Intl.message(
      'عرض جميع المعاملات',
      name: 'viewAllTransactions',
      desc: 'زر لعرض كل المعاملات',
    );
  }

  String get myCards {
    return Intl.message('بطاقاتي', name: 'myCards', desc: 'عنوان قسم البطاقات');
  }

  String get addCardInfo {
    return Intl.message(
      'أضف بطاقة لتفعيل الإيداع الفوري من أي مكان في العالم.',
      name: 'addCardInfo',
      desc: 'وصف قسم إضافة بطاقة',
    );
  }

  String get addNewCard {
    return Intl.message(
      'أضف بطاقة جديدة',
      name: 'addNewCard',
      desc: 'زر لإضافة بطاقة جديدة',
    );
  }

  String get myBankAccounts {
    return Intl.message(
      'حساباتي البنكية',
      name: 'myBankAccounts',
      desc: 'عنوان قسم الحسابات البنكية',
    );
  }

  String get addBankInfo {
    return Intl.message(
      'اربط حساباً بنكياً لتمويل محفظتك أو سحب الأرباح بأمان.',
      name: 'addBankInfo',
      desc: 'وصف قسم ربط الحساب البنكي',
    );
  }

  String get addNewBankAccount {
    return Intl.message(
      'أضف حساباً بنكياً جديداً',
      name: 'addNewBankAccount',
      desc: 'زر لإضافة حساب بنكي جديد',
    );
  }

  String get yourBalance {
    return Intl.message('رصيدك', name: 'yourBalance', desc: 'عنوان عرض الرصيد');
  }

  String get withdrawalAmount {
    return Intl.message(
      'مبلغ السحب',
      name: 'withdrawalAmount',
      desc: 'حقل إدخال مبلغ السحب',
    );
  }

  String get minimumAmount {
    return Intl.message(
      'الحد الأدنى 100.00 جنيه',
      name: 'minimumAmount',
      desc: 'وصف الحد الأدنى للسحب',
    );
  }

  String get chooseCard {
    return Intl.message(
      'اختر بطاقة',
      name: 'chooseCard',
      desc: 'عنوان اختيار البطاقة',
    );
  }

  String get banqueMisr {
    return Intl.message('بنك مصر', name: 'banqueMisr', desc: 'اسم بنك مصر');
  }

  String get bankCIB {
    return Intl.message('بنك CIB', name: 'bankCIB', desc: 'اسم بنك CIB');
  }

  String get addNewBank {
    return Intl.message(
      'أضف بنك جديد',
      name: 'addNewBank',
      desc: 'زر لإضافة بنك جديد',
    );
  }

  String get latestActivity {
    return Intl.message(
      'آخر النشاطات',
      name: 'latestActivity',
      desc: 'عنوان يعرض أحدث النشاطات في الحساب',
    );
  }

  String get all {
    return Intl.message(
      'الكل',
      name: 'all',
      desc: 'زر يعرض كل العناصر أو النشاطات',
    );
  }

  String get viewAssets {
    return Intl.message(
      'اعرض أصولك بعملتك المفضلة',
      name: 'viewAssets',
      desc: '',
      args: [],
    );
  }

  String get propertyPricesEg {
    return Intl.message(
      'جميع أسعار العقارات بالجنيه المصري.',
      name: 'propertyPricesEg',
      desc: '',
      args: [],
    );
  }

  String get propertyPricesNote {
    return Intl.message(
      'المبالغ المعروضة بعملات أخرى تقديرية للمرجعية فقط.',
      name: 'propertyPricesNote',
      desc: '',
      args: [],
    );
  }

  String get transactionsEg {
    return Intl.message(
      'جميع المعاملات تتم بالجنيه المصري',
      name: 'transactionsEg',
      desc: '',
      args: [],
    );
  }

  String get transactionsNote {
    return Intl.message(
      'يتم حفظ أموالك وتسويتها بأمان بالجنيه المصري.',
      name: 'transactionsNote',
      desc: '',
      args: [],
    );
  }

  String get displayCurrencyNote {
    return Intl.message(
      'عرض العملة هو للمرجعية فقط',
      name: 'displayCurrencyNote',
      desc: '',
      args: [],
    );
  }

  String get convertedValuesNote {
    return Intl.message(
      'القيم المحوّلة بعملتك المفضلة هي تقديرات.',
      name: 'convertedValuesNote',
      desc: '',
      args: [],
    );
  }

  String get cardNumber {
    return Intl.message('رقم البطاقة', name: 'cardNumber', desc: '', args: []);
  }

  String get cardholderName {
    return Intl.message(
      'اسم حامل البطاقة',
      name: 'cardholderName',
      desc: '',
      args: [],
    );
  }

  String get placeholderName {
    return Intl.message(
      'الاسم الظاهر',
      name: 'placeholderName',
      desc: '',
      args: [],
    );
  }

  String get cvv {
    return Intl.message('الرمز CVV', name: 'cvv', desc: '', args: []);
  }

  String get expirationDate {
    return Intl.message(
      'تاريخ الانتهاء',
      name: 'expirationDate',
      desc: '',
      args: [],
    );
  }

  String get addCard {
    return Intl.message('إضافة بطاقة', name: 'addCard', desc: '', args: []);
  }

  String get country {
    return Intl.message('الدولة', name: 'country', desc: '', args: []);
  }

  String get cib {
    return Intl.message(
      'البنك التجاري الدولي',
      name: 'cib',
      desc: '',
      args: [],
    );
  }

  String get accountHolderName {
    return Intl.message(
      'اسم صاحب الحساب',
      name: 'accountHolderName',
      desc: '',
      args: [],
    );
  }

  String get enterAccountHolder {
    return Intl.message(
      'ادخل الاسم الكامل لصاحب الحساب',
      name: 'enterAccountHolder',
      desc: '',
      args: [],
    );
  }

  String get iban {
    return Intl.message(
      'رقم الحساب المصرفي الدولي (IBAN)',
      name: 'iban',
      desc: '',
      args: [],
    );
  }

  String get enterIban {
    return Intl.message(
      'ادخل رقم IBAN الخاص بك',
      name: 'enterIban',
      desc: '',
      args: [],
    );
  }

  String get saveCard {
    return Intl.message('حفظ البطاقة', name: 'saveCard', desc: '', args: []);
  }

  String get paymentMethod {
    return Intl.message(
      'طريقة الدفع',
      name: 'paymentMethod',
      desc: '',
      args: [],
    );
  }

  String get card {
    return Intl.message('بطاقة', name: 'card', desc: '', args: []);
  }

  String get bank {
    return Intl.message('حساب بنكي', name: 'bank', desc: '', args: []);
  }

  String get applePay {
    return Intl.message("ابل باي", name: 'applePay', desc: '', args: []);
  }

  String get addNewApplePay {
    return Intl.message(
      'أضف Apple Pay جديد',
      name: 'addNewApplePay',
      desc: '',
      args: [],
    );
  }

  String get fundsAdded {
    return Intl.message(
      'تمت إضافة الأموال بنجاح',
      name: 'fundsAdded',
      desc: '',
      args: [],
    );
  }

  String get fundsAddedNote {
    return Intl.message(
      'تمت إضافته إلى محفظتك.',
      name: 'fundsAddedNote',
      desc: '',
      args: [],
    );
  }

  String get makeAnotherDeposit {
    return Intl.message(
      'قم بإيداع آخر',
      name: 'makeAnotherDeposit',
      desc: '',
      args: [],
    );
  }

  String get cardNumber16Digits {
    return Intl.message(
      'يجب أن يحتوي رقم البطاقة على 16 رقمًا',
      name: 'cardNumber16Digits',
      desc: '',
      args: [],
    );
  }

  String get cvv3Digits {
    return Intl.message(
      'يجب أن يتكون رمز CVV من 3 أرقام',
      name: 'cvv3Digits',
      desc: '',
      args: [],
    );
  }

  String get invalidExpirationDate {
    return Intl.message(
      'تاريخ انتهاء غير صالح',
      name: 'invalidExpirationDate',
      desc: '',
      args: [],
    );
  }

  String get cardExpired {
    return Intl.message(
      'انتهت صلاحية البطاقة',
      name: 'cardExpired',
      desc: '',
      args: [],
    );
  }

  String get selectCountry {
    return Intl.message(
      'اختر الدولة',
      name: 'selectCountry',
      desc: '',
      args: [],
    );
  }

  String get viewWallet {
    return Intl.message('عرض المحفظة', name: 'viewWallet', desc: '', args: []);
  }

  String get purchasePrice {
    return Intl.message(
      'سعر الشراء',
      name: 'purchasePrice',
      desc: '',
      args: [],
    );
  }

  String get perSqft {
    return Intl.message('/قدم²', name: 'perSqft', desc: '', args: []);
  }

  String get peopleInvested {
    return Intl.message(
      'استثمر 53 شخصًا خلال اليوم الماضي!',
      name: 'peopleInvested',
      desc: '',
      args: [],
    );
  }

  String get howItWorks {
    return Intl.message('كيف تعمل', name: 'howItWorks', desc: '', args: []);
  }

  String get investShare {
    return Intl.message(
      'استثمر في حصة من هذا العقار',
      name: 'investShare',
      desc: '',
      args: [],
    );
  }

  String get viewDocuments {
    return Intl.message(
      'عرض مستندات الملكية',
      name: 'viewDocuments',
      desc: '',
      args: [],
    );
  }

  String get monthlyIncome {
    return Intl.message(
      'احصل على دخل إيجار شهري',
      name: 'monthlyIncome',
      desc: '',
      args: [],
    );
  }

  String get managedForYou {
    return Intl.message(
      'نحن ندير كل شيء من أجلك',
      name: 'managedForYou',
      desc: '',
      args: [],
    );
  }

  String get investmentGrowth {
    return Intl.message(
      'شاهد استثمارك ينمو',
      name: 'investmentGrowth',
      desc: '',
      args: [],
    );
  }

  String get valueAppreciation {
    return Intl.message(
      'استفد من ارتفاع قيمة العقار',
      name: 'valueAppreciation',
      desc: '',
      args: [],
    );
  }

  String get investmentStrategy {
    return Intl.message(
      'استراتيجية الاستثمار',
      name: 'investmentStrategy',
      desc: '',
      args: [],
    );
  }

  String get capitalGrowth {
    return Intl.message(
      'نمو رأس المال',
      name: 'capitalGrowth',
      desc: '',
      args: [],
    );
  }

  String get capitalGrowthDesc {
    return Intl.message(
      'إمكانات عالية للنمو بسبب اتجاهات السوق والبنية التحتية المستقبلية أو المواقع المميزة.',
      name: 'capitalGrowthDesc',
      desc: '',
      args: [],
    );
  }

  String get highOccupancy {
    return Intl.message(
      'نسبة إشغال مرتفعة',
      name: 'highOccupancy',
      desc: '',
      args: [],
    );
  }

  String get occupancyDesc {
    return Intl.message(
      'نسبة الإشغال المعتادة في هذا المبنى تتجاوز 95٪.',
      name: 'occupancyDesc',
      desc: '',
      args: [],
    );
  }

  String get highEndAmenities {
    return Intl.message(
      'وسائل راحة فاخرة',
      name: 'highEndAmenities',
      desc: '',
      args: [],
    );
  }

  String get amenitiesDesc {
    return Intl.message(
      'تجذب وسائل الراحة المميزة المستأجرين لفترات طويلة وتزيد من عوائد الإيجار.',
      name: 'amenitiesDesc',
      desc: '',
      args: [],
    );
  }

  String get learnInvestmentStrategy {
    return Intl.message(
      'تعرف على المزيد حول استراتيجية الاستثمار',
      name: 'learnInvestmentStrategy',
      desc: '',
      args: [],
    );
  }

  String get investmentCalculator {
    return Intl.message(
      'حاسبة الاستثمار',
      name: 'investmentCalculator',
      desc: '',
      args: [],
    );
  }

  String get projectedValue {
    return Intl.message(
      'القيمة المتوقعة خلال 5 سنوات',
      name: 'projectedValue',
      desc: '',
      args: [],
    );
  }

  String get annualIncome {
    return Intl.message(
      'الدخل السنوي',
      name: 'annualIncome',
      desc: '',
      args: [],
    );
  }

  String get mostPopular {
    return Intl.message(
      'الأكثر شيوعًا',
      name: 'mostPopular',
      desc: '',
      args: [],
    );
  }

  String get whyInvestInEgypt {
    return Intl.message(
      'لماذا تستثمر في مصر؟',
      name: 'whyInvestInEgypt',
      desc: '',
      args: [],
    );
  }

  String get egyptOutperforming {
    return Intl.message(
      'قطاع العقارات في مصر يتفوق على الاتجاهات العالمية',
      name: 'egyptOutperforming',
      desc: '',
      args: [],
    );
  }

  String get globalAverage {
    return Intl.message(
      'المتوسط العالمي',
      name: 'globalAverage',
      desc: '',
      args: [],
    );
  }

  String get egyptAverage {
    return Intl.message('متوسط مصر', name: 'egyptAverage', desc: '', args: []);
  }

  String get viewGlobalBreakdown {
    return Intl.message(
      'عرض التفاصيل العالمية',
      name: 'viewGlobalBreakdown',
      desc: '',
      args: [],
    );
  }

  String get leasingStrategy {
    return Intl.message(
      'استراتيجية التأجير',
      name: 'leasingStrategy',
      desc: '',
      args: [],
    );
  }

  String get leasingStrategyDesc {
    return Intl.message(
      'تركز هذه الاستراتيجية على تحقيق دخل إيجاري ثابت من خلال عقود إيجار طويلة الأجل مع المستأجرين.',
      name: 'leasingStrategyDesc',
      desc: '',
      args: [],
    );
  }

  String get propertyManager {
    return Intl.message(
      'سيتم تعيين مدير للعقار',
      name: 'propertyManager',
      desc: '',
      args: [],
    );
  }

  String get propertyStatus {
    return Intl.message(
      'حالة العقار',
      name: 'propertyStatus',
      desc: '',
      args: [],
    );
  }

  String get readyForRent {
    return Intl.message(
      'جاهز للإيجار',
      name: 'readyForRent',
      desc: '',
      args: [],
    );
  }

  String get currentlyVacant {
    return Intl.message(
      'هذا العقار شاغر حاليًا.',
      name: 'currentlyVacant',
      desc: '',
      args: [],
    );
  }

  String get expectedGrossRent {
    return Intl.message(
      'الإيجار السنوي الإجمالي المتوقع',
      name: 'expectedGrossRent',
      desc: '',
      args: [],
    );
  }

  String get rentPaid {
    return Intl.message(
      'دفعت DIVIDO أكثر من 33 مليونًا في الإيجارات',
      name: 'rentPaid',
      desc: '',
      args: [],
    );
  }

  String get rentGuarantee {
    return Intl.message(
      'ضمان إيجار من DIVIDO',
      name: 'rentGuarantee',
      desc: '',
      args: [],
    );
  }

  String get firstRentPayout {
    return Intl.message(
      'أول دفعة إيجار: مضمونة بحلول 31 يوليو 2025',
      name: 'firstRentPayout',
      desc: '',
      args: [],
    );
  }

  String get firstRentEstimate {
    return Intl.message(
      'نتوقع أول دفعة إيجار بحلول 30 يونيو 2025، مع ضمان السداد في موعد أقصاه 31 يوليو 2025.',
      name: 'firstRentEstimate',
      desc: '',
      args: [],
    );
  }

  String get financialBreakdown {
    return Intl.message(
      'التفاصيل المالية',
      name: 'financialBreakdown',
      desc: '',
      args: [],
    );
  }

  String get acquisitionPrice {
    return Intl.message(
      'سعر الشراء',
      name: 'acquisitionPrice',
      desc: '',
      args: [],
    );
  }

  String get showBreakdown {
    return Intl.message(
      'عرض التفاصيل',
      name: 'showBreakdown',
      desc: '',
      args: [],
    );
  }

  String get annualRentalIncome {
    return Intl.message(
      'الدخل السنوي من الإيجار',
      name: 'annualRentalIncome',
      desc: '',
      args: [],
    );
  }

  String get fundingTimeline {
    return Intl.message(
      'الجدول الزمني للتمويل',
      name: 'fundingTimeline',
      desc: '',
      args: [],
    );
  }

  String get fundingDeadline {
    return Intl.message(
      'الموعد النهائي للتمويل',
      name: 'fundingDeadline',
      desc: '',
      args: [],
    );
  }

  String get conservativeEstimate {
    return Intl.message(
      'هذا تقدير تحفظي لتاريخ إغلاق تمويل العقار.',
      name: 'conservativeEstimate',
      desc: '',
      args: [],
    );
  }

  String get shareCertificates {
    return Intl.message(
      'شهادات الملكية المصدرة',
      name: 'shareCertificates',
      desc: '',
      args: [],
    );
  }

  String get certificatesIssuedTime {
    return Intl.message(
      'سيتم إصدار شهادات حصتك في العقار بعد أسبوعين من تمويل العقار.',
      name: 'certificatesIssuedTime',
      desc: '',
      args: [],
    );
  }

  String get exitOptions {
    return Intl.message(
      'خيارات الخروج',
      name: 'exitOptions',
      desc: '',
      args: [],
    );
  }

  String get exitWindow {
    return Intl.message('نافذة الخروج', name: 'exitWindow', desc: '', args: []);
  }

  String get exitWindowDesc {
    return Intl.message(
      'قم ببيع حصصك بعد عام واحد من خلال برنامج الخروج نصف السنوي.',
      name: 'exitWindowDesc',
      desc: '',
      args: [],
    );
  }

  String get fullPropertySale {
    return Intl.message(
      'بيع العقار بالكامل',
      name: 'fullPropertySale',
      desc: '',
      args: [],
    );
  }

  String get fullSaleDesc {
    return Intl.message(
      'ستتلقى دفعتك بعد بيع العقار.',
      name: 'fullSaleDesc',
      desc: '',
      args: [],
    );
  }

  String get developer {
    return Intl.message(
      'المطور العقاري',
      name: 'developer',
      desc: '',
      args: [],
    );
  }

  String get developerDesc {
    return Intl.message(
      'يركز على إنشاء مشاريع سكنية حديثة وعالية الجودة في مناطق دبي الناشئة، مع التركيز على التميز في التصميم.',
      name: 'developerDesc',
      desc: '',
      args: [],
    );
  }

  String get documents {
    return Intl.message('الوثائق (4)', name: 'documents', desc: '', args: []);
  }

  String get haveQuestions {
    return Intl.message(
      'هل لديك أي أسئلة؟',
      name: 'haveQuestions',
      desc: '',
      args: [],
    );
  }

  String get speakExpert {
    return Intl.message(
      'تحدث إلى خبير عقاري',
      name: 'speakExpert',
      desc: '',
      args: [],
    );
  }

  String get contactUs {
    return Intl.message('اتصل بنا', name: 'contactUs', desc: '', args: []);
  }

  String get similarProperties {
    return Intl.message(
      'عقارات مشابهة',
      name: 'similarProperties',
      desc: '',
      args: [],
    );
  }

  String get startInvesting {
    return Intl.message(
      'ابدأ الاستثمار',
      name: 'startInvesting',
      desc: '',
      args: [],
    );
  }

  String get virtualTour {
    return Intl.message(
      'جولة افتراضية',
      name: 'virtualTour',
      desc: '',
      args: [],
    );
  }

  String get addedToWishlist {
    return Intl.message(
      'تمت الإضافة إلى المفضلة',
      name: 'addedToWishlist',
      desc: '',
      args: [],
    );
  }

  String get propertySaved {
    return Intl.message(
      'تم حفظ هذا العقار. يمكنك مشاهدته في أي وقت ضمن المفضلة',
      name: 'propertySaved',
      desc: '',
      args: [],
    );
  }

  String get swipeUpDown {
    return Intl.message(
      'اسحب لأعلى أو لأسفل\nبأصبع واحد',
      name: 'swipeUpDown',
      desc: '',
      args: [],
    );
  }

  String get swipeLeftRight {
    return Intl.message(
      'اسحب لليسار أو لليمين\nبأصبع واحد',
      name: 'swipeLeftRight',
      desc: '',
      args: [],
    );
  }

  String get pinchZoom {
    return Intl.message(
      'قرّب أو بعد بأصبعين',
      name: 'pinchZoom',
      desc: '',
      args: [],
    );
  }

  String get masterCard {
    return Intl.message('ماستركارد', name: 'masterCard', desc: '', args: []);
  }

  String get investmentStrategies {
    return Intl.message(
      'استراتيجيات الاستثمار لدينا',
      name: 'investmentStrategies',
      desc: '',
      args: [],
    );
  }

  String get highYield {
    return Intl.message('عائد مرتفع', name: 'highYield', desc: '', args: []);
  }

  String get highYieldDesc {
    return Intl.message(
      'عقارات توفر دخلًا إيجاريًا أعلى من المتوسط لزيادة التدفق النقدي.',
      name: 'highYieldDesc',
      desc: '',
      args: [],
    );
  }

  String get balanced {
    return Intl.message('متوازن', name: 'balanced', desc: '', args: []);
  }

  String get balancedDesc {
    return Intl.message(
      'نهج متوازن يجمع بين دخل ثابت، ونمو قوي، وحماية رأس المال.',
      name: 'balancedDesc',
      desc: '',
      args: [],
    );
  }

  String get fixNFlip {
    return Intl.message('شراء وتجديد', name: 'fixNFlip', desc: '', args: []);
  }

  String get fixNFlipDesc {
    return Intl.message(
      'شراء عقارات بأقل من قيمتها، تجديدها، وبيعها لتحقيق ربح سريع.',
      name: 'fixNFlipDesc',
      desc: '',
      args: [],
    );
  }

  String get okay {
    return Intl.message('حسنًا', name: 'okay', desc: '', args: []);
  }

  String get congratulations {
    return Intl.message(
      'تهانينا!',
      name: 'congratulations',
      desc: '',
      args: [],
    );
  }

  String get investmentPlaced {
    return Intl.message(
      'تم تنفيذ استثمارك بنجاح.\nيمكنك الآن متابعة الأداء.',
      name: 'investmentPlaced',
      desc: '',
      args: [],
    );
  }

  String get transactionCompleteTime {
    return Intl.message(
      'سيتم إتمام معاملتك خلال ~4 أيام',
      name: 'transactionCompleteTime',
      desc: '',
      args: [],
    );
  }

  String get amount {
    return Intl.message('المبلغ', name: 'amount', desc: '', args: []);
  }

  String get dividoProperty {
    return Intl.message(
      'عقار Divido',
      name: 'dividoProperty',
      desc: '',
      args: [],
    );
  }

  String get errorSharingImage {
    return Intl.message(
      'حدث خطأ أثناء مشاركة الصورة',
      name: 'errorSharingImage',
      desc: '',
      args: [],
    );
  }

  String get errorSharingImageMsg {
    return Intl.message(
      'خطأ أثناء مشاركة الصورة:',
      name: 'errorSharingImageMsg',
      desc: '',
      args: [],
    );
  }

  String get addBookmark {
    return Intl.message(
      'إضافة إلى العلامات',
      name: 'addBookmark',
      desc: '',
      args: [],
    );
  }

  String get addToReadingList {
    return Intl.message(
      'إضافة إلى قائمة القراءة',
      name: 'addToReadingList',
      desc: '',
      args: [],
    );
  }

  String get firstRentPayouttext {
    return Intl.message(
      'أول دفعة إيجار',
      name: 'firstRentPayouttext',
      desc: '',
      args: [],
    );
  }

  String get guaranteedDate {
    return Intl.message(
      'مضمونة بحلول 31 يوليو 2025',
      name: 'guaranteedDate',
      desc: '',
      args: [],
    );
  }

  String get estimateInfo {
    return Intl.message(
      'هذا تقدير للسنة الأولى من التملك.',
      name: 'estimateInfo',
      desc: '',
      args: [],
    );
  }

  String get netIncome {
    return Intl.message('صافي الدخل', name: 'netIncome', desc: '', args: []);
  }

  String get maintenance {
    return Intl.message('الصيانة', name: 'maintenance', desc: '', args: []);
  }

  String get serviceCharges {
    return Intl.message(
      'رسوم الخدمة',
      name: 'serviceCharges',
      desc: '',
      args: [],
    );
  }

  String get grossRent {
    return Intl.message(
      'الإيجار الإجمالي',
      name: 'grossRent',
      desc: '',
      args: [],
    );
  }

  String get serviceFeeNote {
    return Intl.message(
      'تشمل رسوم خدمة Divido بنسبة 1.5%',
      name: 'serviceFeeNote',
      desc: '',
      args: [],
    );
  }

  String get exploreExitOptions {
    return Intl.message(
      'استكشف خيارات الخروج',
      name: 'exploreExitOptions',
      desc: '',
      args: [],
    );
  }

  String get annualAppreciation {
    return Intl.message(
      'النمو السنوي',
      name: 'annualAppreciation',
      desc: '',
      args: [],
    );
  }

  String get hideBreakdown {
    return Intl.message(
      'إخفاء التفاصيل',
      name: 'hideBreakdown',
      desc: '',
      args: [],
    );
  }

  String get viewProperties {
    return Intl.message(
      'عرض العقارات',
      name: 'viewProperties',
      desc: '',
      args: [],
    );
  }

  String get investmentPlacedMessage {
    return Intl.message(
      'تم تنفيذ استثمارك بنجاح.\nيمكنك الآن متابعة أدائه.',
      name: 'investmentPlacedMessage',
      desc: '',
      args: [],
    );
  }

  String get map {
    return Intl.message('الخريطة', name: 'map', desc: '', args: []);
  }

  String get viewYourInvestments {
    return Intl.message(
      'عرض استثماراتك',
      name: 'viewYourInvestments',
      desc: '',
      args: [],
    );
  }

  String get goBack {
    return Intl.message('الرجوع', name: 'goBack', desc: '', args: []);
  }

  String get appreciation {
    return Intl.message(
      'الزيادة في القيمة',
      name: 'appreciation',
      desc: '',
      args: [],
    );
  }

  String get remove {
    return Intl.message('إزالة', name: 'remove', desc: '', args: []);
  }

  String get propertyDescription {
    return Intl.message(
      'غرفة نوم واحدة في الغزلان، ذا جرينز (2-206)',
      name: 'propertyDescription',
      desc: '',
      args: [],
    );
  }

  String get investToUnlock {
    return Intl.message(
      'استثمر 5000 جنيه مصري أو أكثر للوصول',
      name: 'investToUnlock',
      desc: '',
      args: [],
    );
  }

  String get total {
    return Intl.message('الإجمالي', name: 'total', desc: '', args: []);
  }

  String get investmentPrompt {
    return Intl.message(
      'كم ترغب في الاستثمار؟',
      name: 'investmentPrompt',
      desc: '',
      args: [],
    );
  }

  String get keyRisks {
    return Intl.message(
      'المخاطر الرئيسية',
      name: 'keyRisks',
      desc: '',
      args: [],
    );
  }

  String get paymentTerms {
    return Intl.message('شروط الدفع', name: 'paymentTerms', desc: '', args: []);
  }

  String get keyFacts {
    return Intl.message(
      'الحقائق الرئيسية',
      name: 'keyFacts',
      desc: '',
      args: [],
    );
  }

  String get confirmAgreement {
    return Intl.message(
      'من خلال تأكيد استثمارك، فإنك توافق على',
      name: 'confirmAgreement',
      desc: '',
      args: [],
    );
  }

  String get iAgree {
    return Intl.message('أوافق', name: 'iAgree', desc: '', args: []);
  }

  String get investmentNote {
    return Intl.message(
      'يتم استثمارك في عقارات فردية، كل منها يعمل بشكل مستقل وفقًا لظروف السوق. هذا ليس استثمارًا جماعيًا أو مُدارًا.',
      name: 'investmentNote',
      desc: '',
      args: [],
    );
  }

  String get totalRentReceived {
    return Intl.message(
      'إجمالي الإيجار المستلم',
      name: 'totalRentReceived',
      desc: '',
      args: [],
    );
  }

  String get lastPayment {
    return Intl.message(
      'آخر دفعة (28 يونيو 2025)',
      name: 'lastPayment',
      desc: '',
      args: [],
    );
  }

  String get nextExpectedPayment {
    return Intl.message(
      'الدفعة المتوقعة التالية',
      name: 'nextExpectedPayment',
      desc: '',
      args: [],
    );
  }

  String get statusActive {
    return Intl.message('نشط (6)', name: 'statusActive', desc: '', args: []);
  }

  String get statusPending {
    return Intl.message(
      'قيد الانتظار (2)',
      name: 'statusPending',
      desc: '',
      args: [],
    );
  }

  String get likelyRange {
    return Intl.message(
      'النطاق المحتمل',
      name: 'likelyRange',
      desc: '',
      args: [],
    );
  }

  String get projection {
    return Intl.message('التوقعات', name: 'projection', desc: '', args: []);
  }

  String get portfolioValue {
    return Intl.message(
      'قيمة المحفظة',
      name: 'portfolioValue',
      desc: '',
      args: [],
    );
  }

  String get propertiesOwned {
    return Intl.message(
      'العقارات المملوكة',
      name: 'propertiesOwned',
      desc: '',
      args: [],
    );
  }

  String get occupancyRate {
    return Intl.message(
      'معدل الإشغال',
      name: 'occupancyRate',
      desc: '',
      args: [],
    );
  }

  String get totalAppreciation {
    return Intl.message(
      'إجمالي الزيادة في القيمة',
      name: 'totalAppreciation',
      desc: '',
      args: [],
    );
  }

  String get rentalPayouts {
    return Intl.message(
      'عوائد الإيجار',
      name: 'rentalPayouts',
      desc: '',
      args: [],
    );
  }

  String get myInvestments {
    return Intl.message(
      'استثماراتي',
      name: 'myInvestments',
      desc: '',
      args: [],
    );
  }

  String get viewPropertyDetails {
    return Intl.message(
      'عرض تفاصيل العقار',
      name: 'viewPropertyDetails',
      desc: '',
      args: [],
    );
  }

  String get propertyPrice {
    return Intl.message(
      'سعر العقار',
      name: 'propertyPrice',
      desc: '',
      args: [],
    );
  }

  String get earningsOverTime {
    return Intl.message(
      'أرباحك مع مرور الوقت',
      name: 'earningsOverTime',
      desc: '',
      args: [],
    );
  }

  String get monthlyDeposits {
    return Intl.message(
      'الودائع الشهرية',
      name: 'monthlyDeposits',
      desc: '',
      args: [],
    );
  }

  String get portfolioAfter5Years {
    return Intl.message(
      'القيمة المتوقعة للمحفظة بعد 5 سنوات',
      name: 'portfolioAfter5Years',
      desc: '',
      args: [],
    );
  }

  String get monthlyIncomeAfter5Years {
    return Intl.message(
      'الدخل الشهري بعد 5 سنوات',
      name: 'monthlyIncomeAfter5Years',
      desc: '',
      args: [],
    );
  }

  String get chartNote {
    return Intl.message(
      'تتضمن هذه الرسوم البيانية الودائع الشهرية، وعائدات الإيجار المعاد استثمارها، وزيادة بنسبة 30٪ في قيمة العقار كل 5 سنوات.',
      name: 'chartNote',
      desc: '',
      args: [],
    );
  }

  String get calculatorNote {
    return Intl.message(
      'تُظهر هذه الآلة الحاسبة القيم المستقبلية التقديرية بناءً على مدخلات قابلة للتعديل. وهي لغرض التوضيح فقط وليست ضمانًا للنتائج المستقبلية.',
      name: 'calculatorNote',
      desc: '',
      args: [],
    );
  }

  String get myProperties {
    return Intl.message('عقاراتي', name: 'myProperties', desc: '', args: []);
  }

  String get seeAll {
    return Intl.message('عرض الكل', name: 'seeAll', desc: '', args: []);
  }

  String get investedAmount {
    return Intl.message(
      'المبلغ المستثمر',
      name: 'investedAmount',
      desc: '',
      args: [],
    );
  }

  String get currentInvestmentValue {
    return Intl.message(
      'قيمة الاستثمار الحالية',
      name: 'currentInvestmentValue',
      desc: '',
      args: [],
    );
  }

  String get ownershipShare {
    return Intl.message(
      'حصة الملكية',
      name: 'ownershipShare',
      desc: '',
      args: [],
    );
  }

  String get expectedNetRentalYield {
    return Intl.message(
      'صافي العائد الإيجاري المتوقع',
      name: 'expectedNetRentalYield',
      desc: '',
      args: [],
    );
  }

  String get profitNote {
    return Intl.message(
      'توزيعات الأرباح أقل هذا الشهر بسبب انخفاض الحجوزات في مايو.',
      name: 'profitNote',
      desc: '',
      args: [],
    );
  }

  String get kickstartInvestment {
    return Intl.message(
      'ابدأ رحلتك الاستثمارية',
      name: 'kickstartInvestment',
      desc: '',
      args: [],
    );
  }

  String get firstInvestmentPrompt {
    return Intl.message(
      'ابدأ باستثمارك الأول لتفعيل لوحة التحكم الخاصة بك.',
      name: 'firstInvestmentPrompt',
      desc: '',
      args: [],
    );
  }

  String get startInvestingtohelp {
    return Intl.message(
      'دعنا نساعدك على البدء في الاستثمار',
      name: 'startInvestingtohelp',
      desc: '',
      args: [],
    );
  }

  String get getStarted {
    return Intl.message('ابدأ الآن', name: 'getStarted', desc: '', args: []);
  }

  String get diversificationNote {
    return Intl.message(
      'تم توزيع استثمارك عبر عدة عقارات. يمكنك تخصيصه في أي وقت.',
      name: 'diversificationNote',
      desc: '',
      args: [],
    );
  }

  String get bronzeLevel {
    return Intl.message(
      'المستوى البرونزي',
      name: 'bronzeLevel',
      desc: '',
      args: [],
    );
  }

  String get currentValuation {
    return Intl.message(
      'التقييم الحالي',
      name: 'currentValuation',
      desc: '',
      args: [],
    );
  }

  String get totalRentPaid {
    return Intl.message(
      'إجمالي الإيجار المدفوع',
      name: 'totalRentPaid',
      desc: '',
      args: [],
    );
  }

  String get and {
    return Intl.message('و', name: 'and', desc: '', args: []);
  }

  String get investmentAmount {
    return Intl.message(
      'قيمة الاستثمار',
      name: 'investmentAmount',
      desc: '',
      args: [],
    );
  }

  String get currentRentalIncome {
    return Intl.message(
      'الدخل الإيجاري الحالي',
      name: 'currentRentalIncome',
      desc: '',
      args: [],
    );
  }

  String get monthlyIncomee {
    return Intl.message(
      'الدخل الشهري',
      name: 'monthlyIncomee',
      desc: '',
      args: [],
    );
  }

  String get defaultText {
    return Intl.message('Default', name: 'defaultText', desc: '', args: []);
  }

  String get referrals {
    return Intl.message('الإحالات', name: 'referrals', desc: '', args: []);
  }

  String get rewardsEarned {
    return Intl.message(
      'المكافآت المكتسبة',
      name: 'rewardsEarned',
      desc: '',
      args: [],
    );
  }

  String get cashback {
    return Intl.message('استرداد نقدي', name: 'cashback', desc: '', args: []);
  }

  String get promotions {
    return Intl.message('العروض', name: 'promotions', desc: '', args: []);
  }

  String get bronze {
    return Intl.message('برونزي', name: 'bronze', desc: '', args: []);
  }

  String get silver {
    return Intl.message('فضي', name: 'silver', desc: '', args: []);
  }

  String get shareLink {
    return Intl.message('مشاركة الرابط', name: 'shareLink', desc: '', args: []);
  }

  String get yourReferralStats {
    return Intl.message(
      'إحصائيات الإحالة الخاصة بك',
      name: 'yourReferralStats',
      desc: '',
      args: [],
    );
  }

  String get inviteAFriendTitle {
    return Intl.message(
      'ادعُ صديقًا',
      name: 'inviteAFriendTitle',
      desc: '',
      args: [],
    );
  }

  String get inviteAFriendDesc {
    return Intl.message(
      'شارك رابط الدعوة أدناه.',
      name: 'inviteAFriendDesc',
      desc: '',
      args: [],
    );
  }

  String get theyGet150Title {
    return Intl.message(
      'سيحصل على 150 جنيه',
      name: 'theyGet150Title',
      desc: '',
      args: [],
    );
  }

  String get theyGet150Desc {
    return Intl.message(
      'عند التسجيل وإكمال البيانات.',
      name: 'theyGet150Desc',
      desc: '',
      args: [],
    );
  }

  String get youGet150Title {
    return Intl.message(
      'ستحصل على 150 جنيه',
      name: 'youGet150Title',
      desc: '',
      args: [],
    );
  }

  String get youGet150Desc {
    return Intl.message(
      'عند استثماره 2,000 جنيه أو أكثر.',
      name: 'youGet150Desc',
      desc: '',
      args: [],
    );
  }

  String get bonusNote {
    return Intl.message(
      'ستحصل على المكافأة بعد اكتمال التمويل.',
      name: 'bonusNote',
      desc: '',
      args: [],
    );
  }

  String get friendsJoined {
    return Intl.message(
      'الأصدقاء الذين انضموا',
      name: 'friendsJoined',
      desc: '',
      args: [],
    );
  }

  String get friendsInvested {
    return Intl.message(
      'الأصدقاء الذين استثمروا',
      name: 'friendsInvested',
      desc: '',
      args: [],
    );
  }

  String get referAndEarn {
    return Intl.message('ادعُ واربح', name: 'referAndEarn', desc: '', args: []);
  }

  String get referAndEarnDesc {
    return Intl.message(
      'ادعُ صديقًا وستحصلان على 150 جنيه عند استثماره 2,000 جنيه أو أكثر.',
      name: 'referAndEarnDesc',
      desc: '',
      args: [],
    );
  }

  String get invested {
    return Intl.message('استثمر', name: 'invested', desc: '', args: []);
  }

  String get referralBonus {
    return Intl.message(
      'مكافأة إحالة 10 جنيه',
      name: 'referralBonus',
      desc: '',
      args: [],
    );
  }

  String get cashbackRate {
    return Intl.message(
      '0.5% استرداد نقدي',
      name: 'cashbackRate',
      desc: '',
      args: [],
    );
  }

  String get supportAccess {
    return Intl.message(
      'الوصول للدعم الأساسي',
      name: 'supportAccess',
      desc: '',
      args: [],
    );
  }

  String get gold {
    return Intl.message('ذهبي', name: 'gold', desc: '', args: []);
  }

  String get locked {
    return Intl.message('مقفل', name: 'locked', desc: '', args: []);
  }

  String get currents {
    return Intl.message('الحالي', name: 'current', desc: '', args: []);
  }

  String get zeroInvested {
    return Intl.message(
      '٠.٠٠ جنيه مستثمر',
      name: 'zeroInvested',
      desc: '',
      args: [],
    );
  }

  String get nineNineNineInvested {
    return Intl.message(
      '٩٩٩ جنيه مستثمر',
      name: 'nineNineNineInvested',
      desc: '',
      args: [],
    );
  }

  String get securityPrivacy {
    return Intl.message(
      'الأمان والخصوصية',
      name: 'securityPrivacy',
      desc: '',
      args: [],
    );
  }

  String get settings {
    return Intl.message('الإعدادات', name: 'settings', desc: '', args: []);
  }

  String get learnWithDivido {
    return Intl.message(
      'تعلّم مع ديفيدو',
      name: 'learnWithDivido',
      desc: '',
      args: [],
    );
  }

  String get savedProperties {
    return Intl.message(
      'العقارات المحفوظة',
      name: 'savedProperties',
      desc: '',
      args: [],
    );
  }

  String get myAccount {
    return Intl.message('حسابي', name: 'myAccount', desc: '', args: []);
  }

  String get sendUsMessage {
    return Intl.message('راسلنا', name: 'sendUsMessage', desc: '', args: []);
  }

  String get needHelpUpdatingInfo {
    return Intl.message(
      'تحتاج مساعدة في تحديث المعلومات؟',
      name: 'needHelpUpdatingInfo',
      desc: '',
      args: [],
    );
  }

  String get deleteAccount {
    return Intl.message(
      'هل تريد حذف حسابك؟',
      name: 'deleteAccount',
      desc: '',
      args: [],
    );
  }

  String get deleteAccountWarning {
    return Intl.message(
      'سيتم حذف بيانات حسابك نهائيًا.',
      name: 'deleteAccountWarning',
      desc: '',
      args: [],
    );
  }

  String get deleteAccountConfirm {
    return Intl.message(
      'هذا الإجراء لا يمكن التراجع عنه.',
      name: 'deleteAccountConfirm',
      desc: '',
      args: [],
    );
  }

  String get keepMyAccount {
    return Intl.message(
      'الاحتفاظ بالحساب',
      name: 'keepMyAccount',
      desc: '',
      args: [],
    );
  }

  String get deleteMyAccount {
    return Intl.message(
      'حذف الحساب',
      name: 'deleteMyAccount',
      desc: '',
      args: [],
    );
  }

  String get logout {
    return Intl.message('تسجيل الخروج', name: 'logout', desc: '', args: []);
  }

  String get version {
    return Intl.message('الإصدار', name: 'version', desc: '', args: []);
  }

  String get update {
    return Intl.message('تحديث', name: 'update', desc: '', args: []);
  }

  String get lessonsCompleted {
    return Intl.message(
      'الدروس المكتملة',
      name: 'lessonsCompleted',
      desc: '',
      args: [],
    );
  }

  String get language {
    return Intl.message('اللغة', name: 'language', desc: '', args: []);
  }

  String get currency {
    return Intl.message('العملة', name: 'currency', desc: '', args: []);
  }

  String get enablePushNotifications {
    return Intl.message(
      'تفعيل الإشعارات',
      name: 'enablePushNotifications',
      desc: '',
      args: [],
    );
  }

  String get enablePushNotificationsDesc {
    return Intl.message(
      'فعّل الإشعارات لتصلك تحديثات استثماراتك لحظيًا.',
      name: 'enablePushNotificationsDesc',
      desc: '',
      args: [],
    );
  }

  String get learn {
    return Intl.message('تعلّم', name: 'learn', desc: '', args: []);
  }

  String get stories {
    return Intl.message('قصص', name: 'stories', desc: '', args: []);
  }

  String get insights {
    return Intl.message('رؤى', name: 'insights', desc: '', args: []);
  }

  String get dividoVoices {
    return Intl.message(
      'أصوات ديفيدو',
      name: 'dividoVoices',
      desc: '',
      args: [],
    );
  }

  String get seeOthersGoals {
    return Intl.message(
      'شاهد كيف حقق الآخرون أهدافهم.',
      name: 'seeOthersGoals',
      desc: '',
      args: [],
    );
  }

  String get selectCurrency {
    return Intl.message(
      'اختر عملتك',
      name: 'selectCurrency',
      desc: '',
      args: [],
    );
  }

  String get preferences {
    return Intl.message('التفضيلات', name: 'preferences', desc: '', args: []);
  }

  String get occupation {
    return Intl.message('الوظيفة', name: 'occupation', desc: '', args: []);
  }

  String get employe {
    return Intl.message('أنا موظف', name: 'employe', desc: '', args: []);
  }

  String get mobileNumber {
    return Intl.message('رقم الجوال', name: 'mobileNumber', desc: '', args: []);
  }

  String get egyptianPound {
    return Intl.message(
      'الجنيه المصري',
      name: 'egyptianPound',
      desc: '',
      args: [],
    );
  }

  String get saudiRiyal {
    return Intl.message(
      'الريال السعودي',
      name: 'saudiRiyal',
      desc: '',
      args: [],
    );
  }

  String get usDollar {
    return Intl.message(
      'الدولار الأمريكي',
      name: 'usDollar',
      desc: '',
      args: [],
    );
  }

  String get uaeDirham {
    return Intl.message(
      'الدرهم الإماراتي',
      name: 'uaeDirham',
      desc: '',
      args: [],
    );
  }

  String get euro {
    return Intl.message('اليورو (€)', name: 'euro', desc: '', args: []);
  }

  String get britishPound {
    return Intl.message(
      'الجنيه الإسترليني (£)',
      name: 'britishPound',
      desc: '',
      args: [],
    );
  }

  String get learnWith {
    return Intl.message('تعلّم مع', name: 'learnWith', desc: '', args: []);
  }

  String get investmentPotentialCalculator {
    return Intl.message(
      'حاسبة العائد الاستثماري',
      name: 'investmentPotentialCalculator',
      desc: '',
      args: [],
    );
  }

  String get aboutDivido {
    return Intl.message('عن ديفيدو', name: 'aboutDivido', desc: '', args: []);
  }

  String get helpSupport {
    return Intl.message(
      'الدعم والمساعدة',
      name: 'helpSupport',
      desc: '',
      args: [],
    );
  }

  String get referFriend {
    return Intl.message(
      'أوصِ أحد أصدقائك',
      name: 'referFriend',
      desc: '',
      args: [],
    );
  }

  String get rateUs {
    return Intl.message('قيّمنا', name: 'rateUs', desc: '', args: []);
  }

  String get introToDivido {
    return Intl.message(
      'مقدمة عن ديفيدو',
      name: 'introToDivido',
      desc: '',
      args: [],
    );
  }

  String get meetTheFounders {
    return Intl.message(
      'تعرف على المؤسسين والقصة وراء ديفيدو',
      name: 'meetTheFounders',
      desc: '',
      args: [],
    );
  }

  String get howDividoWorks {
    return Intl.message(
      'كيف يعمل ديفيدو',
      name: 'howDividoWorks',
      desc: '',
      args: [],
    );
  }

  String get feedbackSurvey {
    return Intl.message(
      'استبيان الملاحظات',
      name: 'feedbackSurvey',
      desc: '',
      args: [],
    );
  }

  String get emailAddress {
    return Intl.message(
      'البريد الإلكتروني',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  String get deactivateAccount {
    return Intl.message(
      'إلغاء تنشيط الحساب',
      name: 'deactivateAccount',
      desc: '',
      args: [],
    );
  }

  String get profileDetails {
    return Intl.message(
      'تفاصيل الملف الشخصي',
      name: 'profileDetails',
      desc: '',
      args: [],
    );
  }

  String get notCropped {
    return Intl.message('غير مقصوصة', name: 'notCropped', desc: '', args: []);
  }

  String get notBlurry {
    return Intl.message('غير ضبابية', name: 'notBlurry', desc: '', args: []);
  }

  String get noReflections {
    return Intl.message(
      'بدون انعكاسات',
      name: 'noReflections',
      desc: '',
      args: [],
    );
  }

  String get or {
    return Intl.message('او', name: 'or', desc: '', args: []);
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
