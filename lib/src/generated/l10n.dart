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

  /// `{count, plural, =0{No heroes yet} =1{1 hero} other{{count} heroes}}`
  String heroCount(num count) {
    return Intl.plural(
      count,
      zero: 'No heroes yet',
      one: '1 hero',
      other: '$count heroes',
      name: 'heroCount',
      desc: '',
      args: [count],
    );
  }

  /// `Welcome`
  String get welcome {
    return Intl.message('Welcome', name: 'welcome', desc: '', args: []);
  }

  /// `Processing failed. Please try again.`
  String get messageErrorProcessingFailed {
    return Intl.message(
      'Processing failed. Please try again.',
      name: 'messageErrorProcessingFailed',
      desc: '',
      args: [],
    );
  }

  /// `Internal server error`
  String get messageErrorInternalServerError {
    return Intl.message(
      'Internal server error',
      name: 'messageErrorInternalServerError',
      desc: '',
      args: [],
    );
  }

  /// `No internet connection. Please check your connection again.`
  String get messageErrorNoInternetConnection {
    return Intl.message(
      'No internet connection. Please check your connection again.',
      name: 'messageErrorNoInternetConnection',
      desc: '',
      args: [],
    );
  }

  /// `Connection lost`
  String get messageErrorLostConnect {
    return Intl.message(
      'Connection lost',
      name: 'messageErrorLostConnect',
      desc: '',
      args: [],
    );
  }

  /// `Message processing failed`
  String get messageErrorProcessFailed {
    return Intl.message(
      'Message processing failed',
      name: 'messageErrorProcessFailed',
      desc: '',
      args: [],
    );
  }

  /// `This value is required`
  String get messageErrorRequire {
    return Intl.message(
      'This value is required',
      name: 'messageErrorRequire',
      desc: '',
      args: [],
    );
  }

  /// `Invalid number`
  String get messageErrorNumberInvalid {
    return Intl.message(
      'Invalid number',
      name: 'messageErrorNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Invalid email`
  String get messageErrorEmailInvalid {
    return Intl.message(
      'Invalid email',
      name: 'messageErrorEmailInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least {length} characters long`
  String messageErrorPasswordMinLength(Object length) {
    return Intl.message(
      'Password must be at least $length characters long',
      name: 'messageErrorPasswordMinLength',
      desc: '',
      args: [length],
    );
  }

  /// `Password is required`
  String get messageErrorPasswordRequire {
    return Intl.message(
      'Password is required',
      name: 'messageErrorPasswordRequire',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get messageErrorConfirmationPassword {
    return Intl.message(
      'Passwords do not match',
      name: 'messageErrorConfirmationPassword',
      desc: '',
      args: [],
    );
  }

  /// `Do not use old passwords`
  String get messageErrorOldPassword {
    return Intl.message(
      'Do not use old passwords',
      name: 'messageErrorOldPassword',
      desc: '',
      args: [],
    );
  }

  /// `Email not confirmed`
  String get messageErrorEmailUnconfirmed {
    return Intl.message(
      'Email not confirmed',
      name: 'messageErrorEmailUnconfirmed',
      desc: '',
      args: [],
    );
  }

  /// `No notifications found`
  String get messageNotificationsFound {
    return Intl.message(
      'No notifications found',
      name: 'messageNotificationsFound',
      desc: '',
      args: [],
    );
  }

  /// `Invalid phone number`
  String get messageErrorInvalidPhoneNumber {
    return Intl.message(
      'Invalid phone number',
      name: 'messageErrorInvalidPhoneNumber',
      desc: '',
      args: [],
    );
  }

  /// `Invalid URL`
  String get messageErrorUrlInvalid {
    return Intl.message(
      'Invalid URL',
      name: 'messageErrorUrlInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Age must be at least {min} years`
  String messageErrorAgeMin(Object min) {
    return Intl.message(
      'Age must be at least $min years',
      name: 'messageErrorAgeMin',
      desc: '',
      args: [min],
    );
  }

  /// `Age must be at most {max} years`
  String messageErrorAgeMax(Object max) {
    return Intl.message(
      'Age must be at most $max years',
      name: 'messageErrorAgeMax',
      desc: '',
      args: [max],
    );
  }

  /// `Invalid password`
  String get messageErrorPasswordInvalid {
    return Intl.message(
      'Invalid password',
      name: 'messageErrorPasswordInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Invalid access token`
  String get errorCodeAccessTokenInvalid {
    return Intl.message(
      'Invalid access token',
      name: 'errorCodeAccessTokenInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Email not confirmed`
  String get errorCodeEmailUnconfirmed {
    return Intl.message(
      'Email not confirmed',
      name: 'errorCodeEmailUnconfirmed',
      desc: '',
      args: [],
    );
  }

  /// `Email already exists`
  String get errorCodeEmailAlreadyExists {
    return Intl.message(
      'Email already exists',
      name: 'errorCodeEmailAlreadyExists',
      desc: '',
      args: [],
    );
  }

  /// `Username already exists`
  String get errorCodeUsernameAlreadyExists {
    return Intl.message(
      'Username already exists',
      name: 'errorCodeUsernameAlreadyExists',
      desc: '',
      args: [],
    );
  }

  /// `Incorrect password`
  String get errorCodePasswordIncorrect {
    return Intl.message(
      'Incorrect password',
      name: 'errorCodePasswordIncorrect',
      desc: '',
      args: [],
    );
  }

  /// `No results found`
  String get errorCodeZeroResults {
    return Intl.message(
      'No results found',
      name: 'errorCodeZeroResults',
      desc: '',
      args: [],
    );
  }

  /// `Invalid answer data`
  String get errorCodeInvalidAnswerData {
    return Intl.message(
      'Invalid answer data',
      name: 'errorCodeInvalidAnswerData',
      desc: '',
      args: [],
    );
  }

  /// `Open settings`
  String get btnOpenLocation {
    return Intl.message(
      'Open settings',
      name: 'btnOpenLocation',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get btnCancel {
    return Intl.message('Cancel', name: 'btnCancel', desc: '', args: []);
  }

  /// `OK`
  String get btnOk {
    return Intl.message('OK', name: 'btnOk', desc: '', args: []);
  }

  /// `Continue with Google`
  String get btnContinueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'btnContinueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Apple`
  String get btnContinueWithApple {
    return Intl.message(
      'Continue with Apple',
      name: 'btnContinueWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Add a language`
  String get btnAddLanguage {
    return Intl.message(
      'Add a language',
      name: 'btnAddLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get btnSave {
    return Intl.message('Save', name: 'btnSave', desc: '', args: []);
  }

  /// `Continue`
  String get btnContinue {
    return Intl.message('Continue', name: 'btnContinue', desc: '', args: []);
  }

  /// `Start the adventure`
  String get btnStartAdventure {
    return Intl.message(
      'Start the adventure',
      name: 'btnStartAdventure',
      desc: '',
      args: [],
    );
  }

  /// `I agree to share`
  String get btnIAgreeToShare {
    return Intl.message(
      'I agree to share',
      name: 'btnIAgreeToShare',
      desc: '',
      args: [],
    );
  }

  /// `I don't agree`
  String get btnIDontAgree {
    return Intl.message(
      'I don\'t agree',
      name: 'btnIDontAgree',
      desc: '',
      args: [],
    );
  }

  /// `Update`
  String get btnUpdate {
    return Intl.message('Update', name: 'btnUpdate', desc: '', args: []);
  }

  /// `Retry`
  String get btnRetry {
    return Intl.message('Retry', name: 'btnRetry', desc: '', args: []);
  }

  /// `Delete account`
  String get btnDeleteAccount {
    return Intl.message(
      'Delete account',
      name: 'btnDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Log out`
  String get btnLogout {
    return Intl.message('Log out', name: 'btnLogout', desc: '', args: []);
  }

  /// `Log out`
  String get btnLogOut {
    return Intl.message('Log out', name: 'btnLogOut', desc: '', args: []);
  }

  /// `Delete`
  String get btnDelete {
    return Intl.message('Delete', name: 'btnDelete', desc: '', args: []);
  }

  /// `Skip for now`
  String get btnSkipForNow {
    return Intl.message(
      'Skip for now',
      name: 'btnSkipForNow',
      desc: '',
      args: [],
    );
  }

  /// `Yes, I did!`
  String get btnYesIDid {
    return Intl.message('Yes, I did!', name: 'btnYesIDid', desc: '', args: []);
  }

  /// `Next question`
  String get btnNextQuestion {
    return Intl.message(
      'Next question',
      name: 'btnNextQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Back home`
  String get btnBackHome {
    return Intl.message('Back home', name: 'btnBackHome', desc: '', args: []);
  }

  /// `Check your answers`
  String get btnCheckYourAnswers {
    return Intl.message(
      'Check your answers',
      name: 'btnCheckYourAnswers',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get btnSubmit {
    return Intl.message('Submit', name: 'btnSubmit', desc: '', args: []);
  }

  /// `Name`
  String get titleName {
    return Intl.message('Name', name: 'titleName', desc: '', args: []);
  }

  /// `Age`
  String get titleAge {
    return Intl.message('Age', name: 'titleAge', desc: '', args: []);
  }

  /// `Log out`
  String get titleLogout {
    return Intl.message('Log out', name: 'titleLogout', desc: '', args: []);
  }

  /// `Do you want to log out?`
  String get titleLogoutConfirm {
    return Intl.message(
      'Do you want to log out?',
      name: 'titleLogoutConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Notification`
  String get titleNotification {
    return Intl.message(
      'Notification',
      name: 'titleNotification',
      desc: '',
      args: [],
    );
  }

  /// `Notification setting`
  String get titleNotificationSetting {
    return Intl.message(
      'Notification setting',
      name: 'titleNotificationSetting',
      desc: '',
      args: [],
    );
  }

  /// `Surgical treatment for severe or congenital conditions in children:`
  String get titleCardCourageDetail {
    return Intl.message(
      'Surgical treatment for severe or congenital conditions in children:',
      name: 'titleCardCourageDetail',
      desc: '',
      args: [],
    );
  }

  /// `Discover the incredible powers inside your body`
  String get desSuperCortex {
    return Intl.message(
      'Discover the incredible powers inside your body',
      name: 'desSuperCortex',
      desc: '',
      args: [],
    );
  }

  /// `Discover the incredible powers inside your body`
  String get desSuperCourage {
    return Intl.message(
      'Discover the incredible powers inside your body',
      name: 'desSuperCourage',
      desc: '',
      args: [],
    );
  }

  /// `A calm space to relax, breathe, and feel better.`
  String get desPlaceZen {
    return Intl.message(
      'A calm space to relax, breathe, and feel better.',
      name: 'desPlaceZen',
      desc: '',
      args: [],
    );
  }

  /// `Enter your name`
  String get hintTextEnterYourName {
    return Intl.message(
      'Enter your name',
      name: 'hintTextEnterYourName',
      desc: '',
      args: [],
    );
  }

  /// `Enter the name of your hospital`
  String get hintTextEnterHospitalName {
    return Intl.message(
      'Enter the name of your hospital',
      name: 'hintTextEnterHospitalName',
      desc: '',
      args: [],
    );
  }

  /// `Favorite song`
  String get hintTextFavoriteSong {
    return Intl.message(
      'Favorite song',
      name: 'hintTextFavoriteSong',
      desc: '',
      args: [],
    );
  }

  /// `Favorite singer`
  String get hintTextFavoriteSinger {
    return Intl.message(
      'Favorite singer',
      name: 'hintTextFavoriteSinger',
      desc: '',
      args: [],
    );
  }

  /// `Enter your age`
  String get hintTextEnterYourAge {
    return Intl.message(
      'Enter your age',
      name: 'hintTextEnterYourAge',
      desc: '',
      args: [],
    );
  }

  /// `How are you feeling?`
  String get hintTextHowFeeling {
    return Intl.message(
      'How are you feeling?',
      name: 'hintTextHowFeeling',
      desc: '',
      args: [],
    );
  }

  /// `Language`
  String get txtLangage {
    return Intl.message('Language', name: 'txtLangage', desc: '', args: []);
  }

  /// `Log in`
  String get txtLogin {
    return Intl.message('Log in', name: 'txtLogin', desc: '', args: []);
  }

  /// `All`
  String get txtAll {
    return Intl.message('All', name: 'txtAll', desc: '', args: []);
  }

  /// `No results found`
  String get txtNoResultFound {
    return Intl.message(
      'No results found',
      name: 'txtNoResultFound',
      desc: '',
      args: [],
    );
  }

  /// `Sponsored by {company}`
  String txtSponsoredBy(Object company) {
    return Intl.message(
      'Sponsored by $company',
      name: 'txtSponsoredBy',
      desc: '',
      args: [company],
    );
  }

  /// `Language`
  String get txtLanguage {
    return Intl.message('Language', name: 'txtLanguage', desc: '', args: []);
  }

  /// `System Language`
  String get txtSystemLanguage {
    return Intl.message(
      'System Language',
      name: 'txtSystemLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Language for AI Conversation`
  String get txtAiConversationLanguage {
    return Intl.message(
      'Language for AI Conversation',
      name: 'txtAiConversationLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Specifies what language (and dialect) the speech recognition will operate in.`
  String get txtSpeechRecognitionLanguage {
    return Intl.message(
      'Specifies what language (and dialect) the speech recognition will operate in.',
      name: 'txtSpeechRecognitionLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Add a language`
  String get txtAddLanguage {
    return Intl.message(
      'Add a language',
      name: 'txtAddLanguage',
      desc: '',
      args: [],
    );
  }

  /// `Selected`
  String get txtSelected {
    return Intl.message('Selected', name: 'txtSelected', desc: '', args: []);
  }

  /// `Hello Super-hero, what’s your name?`
  String get txtHelloSuperHero {
    return Intl.message(
      'Hello Super-hero, what’s your name?',
      name: 'txtHelloSuperHero',
      desc: '',
      args: [],
    );
  }

  /// `How old are you?`
  String get txtHowOldAreYou {
    return Intl.message(
      'How old are you?',
      name: 'txtHowOldAreYou',
      desc: '',
      args: [],
    );
  }

  /// `Where is your hero headquarters?`
  String get txtHeroHeadquarters {
    return Intl.message(
      'Where is your hero headquarters?',
      name: 'txtHeroHeadquarters',
      desc: '',
      args: [],
    );
  }

  /// `Choose your avatar`
  String get txtChooseAvatar {
    return Intl.message(
      'Choose your avatar',
      name: 'txtChooseAvatar',
      desc: '',
      args: [],
    );
  }

  /// `Favorite animal`
  String get txtFavoriteAnimal {
    return Intl.message(
      'Favorite animal',
      name: 'txtFavoriteAnimal',
      desc: '',
      args: [],
    );
  }

  /// `Could we share some information with your hospital?`
  String get txtShareInfoWithHospital {
    return Intl.message(
      'Could we share some information with your hospital?',
      name: 'txtShareInfoWithHospital',
      desc: '',
      args: [],
    );
  }

  /// `(Privacy and Security):`
  String get txtPrivacyAndSecurity {
    return Intl.message(
      '(Privacy and Security):',
      name: 'txtPrivacyAndSecurity',
      desc: '',
      args: [],
    );
  }

  /// `● Your data is encrypted and secure.`
  String get txtYourDataEncrypted {
    return Intl.message(
      '● Your data is encrypted and secure.',
      name: 'txtYourDataEncrypted',
      desc: '',
      args: [],
    );
  }

  /// `● Only shared with your hospital.`
  String get txtOnlySharedWithYourHospital {
    return Intl.message(
      '● Only shared with your hospital.',
      name: 'txtOnlySharedWithYourHospital',
      desc: '',
      args: [],
    );
  }

  /// `Favorite sport`
  String get txtFavoriteSport {
    return Intl.message(
      'Favorite sport',
      name: 'txtFavoriteSport',
      desc: '',
      args: [],
    );
  }

  /// `Favorite activity`
  String get txtFavoriteActivity {
    return Intl.message(
      'Favorite activity',
      name: 'txtFavoriteActivity',
      desc: '',
      args: [],
    );
  }

  /// `Favorite song`
  String get txtFavoriteSong {
    return Intl.message(
      'Favorite song',
      name: 'txtFavoriteSong',
      desc: '',
      args: [],
    );
  }

  /// `Favorite singer`
  String get txtFavoriteSinger {
    return Intl.message(
      'Favorite singer',
      name: 'txtFavoriteSinger',
      desc: '',
      args: [],
    );
  }

  /// `Favorite color`
  String get txtFavoriteColor {
    return Intl.message(
      'Favorite color',
      name: 'txtFavoriteColor',
      desc: '',
      args: [],
    );
  }

  /// `Super Activities`
  String get txtSuperActivities {
    return Intl.message(
      'Super Activities',
      name: 'txtSuperActivities',
      desc: '',
      args: [],
    );
  }

  /// `Modify information`
  String get txtModifyInformation {
    return Intl.message(
      'Modify information',
      name: 'txtModifyInformation',
      desc: '',
      args: [],
    );
  }

  /// `Profile updated successfully`
  String get msgUpdateProfileSuccessfully {
    return Intl.message(
      'Profile updated successfully',
      name: 'msgUpdateProfileSuccessfully',
      desc: '',
      args: [],
    );
  }

  /// `My favorites`
  String get txtMyFavorites {
    return Intl.message(
      'My favorites',
      name: 'txtMyFavorites',
      desc: '',
      args: [],
    );
  }

  /// `seconds`
  String get txtSeconds {
    return Intl.message('seconds', name: 'txtSeconds', desc: '', args: []);
  }

  /// `minutes`
  String get txtMinutes {
    return Intl.message('minutes', name: 'txtMinutes', desc: '', args: []);
  }

  /// `hours`
  String get txtHours {
    return Intl.message('hours', name: 'txtHours', desc: '', args: []);
  }

  /// `sec`
  String get txtSecondsShort {
    return Intl.message('sec', name: 'txtSecondsShort', desc: '', args: []);
  }

  /// `min`
  String get txtMinutesShort {
    return Intl.message('min', name: 'txtMinutesShort', desc: '', args: []);
  }

  /// `h`
  String get txtHoursShort {
    return Intl.message('h', name: 'txtHoursShort', desc: '', args: []);
  }

  /// `Music`
  String get txtMusic {
    return Intl.message('Music', name: 'txtMusic', desc: '', args: []);
  }

  /// `Zen Space`
  String get txtZenSpace {
    return Intl.message('Zen Space', name: 'txtZenSpace', desc: '', args: []);
  }

  /// `Close your eyes and relax`
  String get txtCloseEyesAndRelax {
    return Intl.message(
      'Close your eyes and relax',
      name: 'txtCloseEyesAndRelax',
      desc: '',
      args: [],
    );
  }

  /// `Stories`
  String get txtStories {
    return Intl.message('Stories', name: 'txtStories', desc: '', args: []);
  }

  /// `Close your eyes and listen to a calm story to fly away to the land of dreams.`
  String get txtCalmStoryIntro {
    return Intl.message(
      'Close your eyes and listen to a calm story to fly away to the land of dreams.',
      name: 'txtCalmStoryIntro',
      desc: '',
      args: [],
    );
  }

  /// `My stories`
  String get txtMyStories {
    return Intl.message('My stories', name: 'txtMyStories', desc: '', args: []);
  }

  /// `Close your eyes and listen to a calm story to drift away to the land of dreams.`
  String get txtBedtimeStory {
    return Intl.message(
      'Close your eyes and listen to a calm story to drift away to the land of dreams.',
      name: 'txtBedtimeStory',
      desc: '',
      args: [],
    );
  }

  /// `Choose the theme you prefer, little story explorer!`
  String get txtChooseThemeStory {
    return Intl.message(
      'Choose the theme you prefer, little story explorer!',
      name: 'txtChooseThemeStory',
      desc: '',
      args: [],
    );
  }

  /// `Super courage`
  String get txtSuperCourage {
    return Intl.message(
      'Super courage',
      name: 'txtSuperCourage',
      desc: '',
      args: [],
    );
  }

  /// `Tap the things you did courageously today!`
  String get txtCourageToday {
    return Intl.message(
      'Tap the things you did courageously today!',
      name: 'txtCourageToday',
      desc: '',
      args: [],
    );
  }

  /// `Feel happy`
  String get txtFeelHappy {
    return Intl.message('Feel happy', name: 'txtFeelHappy', desc: '', args: []);
  }

  /// `You smiled a lot today! What made you so happy?`
  String get txtYouSmiledToday {
    return Intl.message(
      'You smiled a lot today! What made you so happy?',
      name: 'txtYouSmiledToday',
      desc: '',
      args: [],
    );
  }

  /// `You are stronger than you think!`
  String get txtStrongerThanYouThink {
    return Intl.message(
      'You are stronger than you think!',
      name: 'txtStrongerThanYouThink',
      desc: '',
      args: [],
    );
  }

  /// `AI Source`
  String get txtAISource {
    return Intl.message('AI Source', name: 'txtAISource', desc: '', args: []);
  }

  /// `Personal information`
  String get txtPersonalInformation {
    return Intl.message(
      'Personal information',
      name: 'txtPersonalInformation',
      desc: '',
      args: [],
    );
  }

  /// `History of Super Courage`
  String get txtSuperCourageHistory {
    return Intl.message(
      'History of Super Courage',
      name: 'txtSuperCourageHistory',
      desc: '',
      args: [],
    );
  }

  /// `Pain awareness`
  String get txtPainAwareness {
    return Intl.message(
      'Pain awareness',
      name: 'txtPainAwareness',
      desc: '',
      args: [],
    );
  }

  /// `Consent awareness`
  String get consentAwareness {
    return Intl.message(
      'Consent awareness',
      name: 'consentAwareness',
      desc: '',
      args: [],
    );
  }

  /// `Consent awareness`
  String get txtConsentAwareness {
    return Intl.message(
      'Consent awareness',
      name: 'txtConsentAwareness',
      desc: '',
      args: [],
    );
  }

  /// `Who is who`
  String get txtWhoIsWho {
    return Intl.message('Who is who', name: 'txtWhoIsWho', desc: '', args: []);
  }

  /// `Quiz`
  String get txtQuiz {
    return Intl.message('Quiz', name: 'txtQuiz', desc: '', args: []);
  }

  /// `Total`
  String get txtTotal {
    return Intl.message('Total', name: 'txtTotal', desc: '', args: []);
  }

  /// `Delete account`
  String get txtDeleteAccount {
    return Intl.message(
      'Delete account',
      name: 'txtDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to delete the account?`
  String get txtConfirmDeleteAccount {
    return Intl.message(
      'Are you sure you want to delete the account?',
      name: 'txtConfirmDeleteAccount',
      desc: '',
      args: [],
    );
  }

  /// `Choose the theme you prefer, little story explorer!`
  String get txtChooseYourTheme {
    return Intl.message(
      'Choose the theme you prefer, little story explorer!',
      name: 'txtChooseYourTheme',
      desc: '',
      args: [],
    );
  }

  /// `Open the transcript`
  String get txtOpenTranscript {
    return Intl.message(
      'Open the transcript',
      name: 'txtOpenTranscript',
      desc: '',
      args: [],
    );
  }

  /// `Manage system notifications`
  String get txtManageSystemNotifications {
    return Intl.message(
      'Manage system notifications',
      name: 'txtManageSystemNotifications',
      desc: '',
      args: [],
    );
  }

  /// `Allow notification`
  String get txtAllowNotification {
    return Intl.message(
      'Allow notification',
      name: 'txtAllowNotification',
      desc: '',
      args: [],
    );
  }

  /// `Show push notification`
  String get txtShowPushNotification {
    return Intl.message(
      'Show push notification',
      name: 'txtShowPushNotification',
      desc: '',
      args: [],
    );
  }

  /// `Sent to parent`
  String get txtSentToParent {
    return Intl.message(
      'Sent to parent',
      name: 'txtSentToParent',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get txtEmail {
    return Intl.message('Email', name: 'txtEmail', desc: '', args: []);
  }

  /// `Silent`
  String get txtSilent {
    return Intl.message('Silent', name: 'txtSilent', desc: '', args: []);
  }

  /// `Sound`
  String get txtSound {
    return Intl.message('Sound', name: 'txtSound', desc: '', args: []);
  }

  /// `How are you feeling today?`
  String get txtHowAreYouFeelingToday {
    return Intl.message(
      'How are you feeling today?',
      name: 'txtHowAreYouFeelingToday',
      desc: '',
      args: [],
    );
  }

  /// `Did you sleep well?`
  String get txtDidYouSleepWell {
    return Intl.message(
      'Did you sleep well?',
      name: 'txtDidYouSleepWell',
      desc: '',
      args: [],
    );
  }

  /// `I slept well`
  String get txtISleptWell {
    return Intl.message(
      'I slept well',
      name: 'txtISleptWell',
      desc: '',
      args: [],
    );
  }

  /// `I slept badly`
  String get txtISleptBadly {
    return Intl.message(
      'I slept badly',
      name: 'txtISleptBadly',
      desc: '',
      args: [],
    );
  }

  /// `If you slept badly, can you tell me why?`
  String get txtIfSleptBadlyCanYouTellMeWhy {
    return Intl.message(
      'If you slept badly, can you tell me why?',
      name: 'txtIfSleptBadlyCanYouTellMeWhy',
      desc: '',
      args: [],
    );
  }

  /// `I was in pain`
  String get txtIWasInPain {
    return Intl.message(
      'I was in pain',
      name: 'txtIWasInPain',
      desc: '',
      args: [],
    );
  }

  /// `I was anxious`
  String get txtIWasAnxious {
    return Intl.message(
      'I was anxious',
      name: 'txtIWasAnxious',
      desc: '',
      args: [],
    );
  }

  /// `I wasn’t sleepy`
  String get txtIWasntSleepy {
    return Intl.message(
      'I wasn’t sleepy',
      name: 'txtIWasntSleepy',
      desc: '',
      args: [],
    );
  }

  /// `Happy? That's fantastic !`
  String get txtHappyThatsFantastic {
    return Intl.message(
      'Happy? That\'s fantastic !',
      name: 'txtHappyThatsFantastic',
      desc: '',
      args: [],
    );
  }

  /// `Tell me how you feel and where it hurts`
  String get txtTellMeHowYouFeelAndWhereItHurts {
    return Intl.message(
      'Tell me how you feel and where it hurts',
      name: 'txtTellMeHowYouFeelAndWhereItHurts',
      desc: '',
      args: [],
    );
  }

  /// `How do you feel?`
  String get txtHowDoYouFeel {
    return Intl.message(
      'How do you feel?',
      name: 'txtHowDoYouFeel',
      desc: '',
      args: [],
    );
  }

  /// `Tell me where it hurts and rate it on a scale from 1 to 10, 1 is just a little and 10 is a lot`
  String get txtTellMeWhereItHurtsAndRate {
    return Intl.message(
      'Tell me where it hurts and rate it on a scale from 1 to 10, 1 is just a little and 10 is a lot',
      name: 'txtTellMeWhereItHurtsAndRate',
      desc: '',
      args: [],
    );
  }

  /// `Did you finish this today?`
  String get txtFinishedToday {
    return Intl.message(
      'Did you finish this today?',
      name: 'txtFinishedToday',
      desc: '',
      args: [],
    );
  }

  /// `Congratulations`
  String get txtCongratulations {
    return Intl.message(
      'Congratulations',
      name: 'txtCongratulations',
      desc: '',
      args: [],
    );
  }

  /// `You won`
  String get txtYouWon {
    return Intl.message('You won', name: 'txtYouWon', desc: '', args: []);
  }

  /// `Star points`
  String get txtStarPoints {
    return Intl.message(
      'Star points',
      name: 'txtStarPoints',
      desc: '',
      args: [],
    );
  }

  /// `Completed`
  String get txtCompleted {
    return Intl.message('Completed', name: 'txtCompleted', desc: '', args: []);
  }

  /// `Questionnaire`
  String get txtQuestionnaire {
    return Intl.message(
      'Questionnaire',
      name: 'txtQuestionnaire',
      desc: '',
      args: [],
    );
  }

  /// `Ready to tickle your brain? Let's play and learn some cool things about your body!`
  String get txtReadyToPlay {
    return Intl.message(
      'Ready to tickle your brain? Let\'s play and learn some cool things about your body!',
      name: 'txtReadyToPlay',
      desc: '',
      args: [],
    );
  }

  /// `Discover`
  String get txtDiscover {
    return Intl.message('Discover', name: 'txtDiscover', desc: '', args: []);
  }

  /// `Who are the actors of your stay? Discover those who make your adventure even more special!`
  String get txtActorsOfYourStay {
    return Intl.message(
      'Who are the actors of your stay? Discover those who make your adventure even more special!',
      name: 'txtActorsOfYourStay',
      desc: '',
      args: [],
    );
  }

  /// `Awareness`
  String get txtAwareness {
    return Intl.message('Awareness', name: 'txtAwareness', desc: '', args: []);
  }

  /// `Your body, your rules! Learn when to say "no!" like a boss.`
  String get txtYourBodyYourRules {
    return Intl.message(
      'Your body, your rules! Learn when to say "no!" like a boss.',
      name: 'txtYourBodyYourRules',
      desc: '',
      args: [],
    );
  }

  /// `Does it hurt or is it just a bit uncomfortable?`
  String get txtDoesItHurt {
    return Intl.message(
      'Does it hurt or is it just a bit uncomfortable?',
      name: 'txtDoesItHurt',
      desc: '',
      args: [],
    );
  }

  /// `Super Cortex Quiz`
  String get txtSuperCortexQuiz {
    return Intl.message(
      'Super Cortex Quiz',
      name: 'txtSuperCortexQuiz',
      desc: '',
      args: [],
    );
  }

  /// `Question`
  String get txtQuestion {
    return Intl.message('Question', name: 'txtQuestion', desc: '', args: []);
  }

  /// `Correct`
  String get txtCorrect {
    return Intl.message('Correct', name: 'txtCorrect', desc: '', args: []);
  }

  /// `Faux`
  String get txtFaux {
    return Intl.message('Faux', name: 'txtFaux', desc: '', args: []);
  }

  /// `Discovery of medical roles`
  String get titleRoleMedical {
    return Intl.message(
      'Discovery of medical roles',
      name: 'titleRoleMedical',
      desc: '',
      args: [],
    );
  }

  /// `Find something you want to learn`
  String get txtFindSomethingToLearn {
    return Intl.message(
      'Find something you want to learn',
      name: 'txtFindSomethingToLearn',
      desc: '',
      args: [],
    );
  }

  /// `You got it? Swipe right!`
  String get txtYouGotItSwipeRight {
    return Intl.message(
      'You got it? Swipe right!',
      name: 'txtYouGotItSwipeRight',
      desc: '',
      args: [],
    );
  }

  /// `Completed ✓`
  String get txtComplete {
    return Intl.message('Completed ✓', name: 'txtComplete', desc: '', args: []);
  }

  /// `Page`
  String get txtPage {
    return Intl.message('Page', name: 'txtPage', desc: '', args: []);
  }

  /// `Awareness of consent`
  String get txtAwarenessOfConsent {
    return Intl.message(
      'Awareness of consent',
      name: 'txtAwarenessOfConsent',
      desc: '',
      args: [],
    );
  }

  /// `What is consent?`
  String get txtWhatIsConsent {
    return Intl.message(
      'What is consent?',
      name: 'txtWhatIsConsent',
      desc: '',
      args: [],
    );
  }

  /// `Did I get it? Give me a big cheesy smile if you did!`
  String get txtDidIGetIt {
    return Intl.message(
      'Did I get it? Give me a big cheesy smile if you did!',
      name: 'txtDidIGetIt',
      desc: '',
      args: [],
    );
  }

  /// `Yes, I understood!`
  String get btnYesIUnderstood {
    return Intl.message(
      'Yes, I understood!',
      name: 'btnYesIUnderstood',
      desc: '',
      args: [],
    );
  }

  /// `Pain vs discomfort`
  String get txtPainVsDiscomfort {
    return Intl.message(
      'Pain vs discomfort',
      name: 'txtPainVsDiscomfort',
      desc: '',
      args: [],
    );
  }

  /// `Now you understand the difference between pain and discomfort Now, let's do a little fun exercise to help you better distinguish them!`
  String get txtUnderstandPainVsDiscomfort {
    return Intl.message(
      'Now you understand the difference between pain and discomfort Now, let\'s do a little fun exercise to help you better distinguish them!',
      name: 'txtUnderstandPainVsDiscomfort',
      desc: '',
      args: [],
    );
  }

  /// `Excellent travail!`
  String get txtExcellentTravail {
    return Intl.message(
      'Excellent travail!',
      name: 'txtExcellentTravail',
      desc: '',
      args: [],
    );
  }

  /// `Start the exercise`
  String get btnStartTheExercise {
    return Intl.message(
      'Start the exercise',
      name: 'btnStartTheExercise',
      desc: '',
      args: [],
    );
  }

  /// `Image`
  String get txtImage {
    return Intl.message('Image', name: 'txtImage', desc: '', args: []);
  }

  /// `Pain`
  String get txtPain {
    return Intl.message('Pain', name: 'txtPain', desc: '', args: []);
  }

  /// `Uncomfortable`
  String get txtUncomfortable {
    return Intl.message(
      'Uncomfortable',
      name: 'txtUncomfortable',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get errorSomethingWrong {
    return Intl.message(
      'Something went wrong',
      name: 'errorSomethingWrong',
      desc: '',
      args: [],
    );
  }

  /// `Confirmation text does not match`
  String get errorConfirmationTextDoesNotMatch {
    return Intl.message(
      'Confirmation text does not match',
      name: 'errorConfirmationTextDoesNotMatch',
      desc: '',
      args: [],
    );
  }

  /// `Today`
  String get txtToday {
    return Intl.message('Today', name: 'txtToday', desc: '', args: []);
  }

  /// `later`
  String get txtLater {
    return Intl.message('later', name: 'txtLater', desc: '', args: []);
  }

  /// `It was scary… but I did it!`
  String get txtScaryText {
    return Intl.message(
      'It was scary… but I did it!',
      name: 'txtScaryText',
      desc: '',
      args: [],
    );
  }

  /// `Level`
  String get txtLevel {
    return Intl.message('Level', name: 'txtLevel', desc: '', args: []);
  }

  /// `Enter your email`
  String get hintTextEnterYourEmail {
    return Intl.message(
      'Enter your email',
      name: 'hintTextEnterYourEmail',
      desc: '',
      args: [],
    );
  }

  /// `Parent Email`
  String get titleParentEmail {
    return Intl.message(
      'Parent Email',
      name: 'titleParentEmail',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'en'),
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
