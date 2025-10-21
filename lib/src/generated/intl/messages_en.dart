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

  static String m0(count) =>
      "${Intl.plural(count, zero: 'No heroes yet', one: '1 hero', other: '${count} heroes')}";

  static String m1(max) => "Age must be at most ${max} years";

  static String m2(min) => "Age must be at least ${min} years";

  static String m3(length) =>
      "Password must be at least ${length} characters long";

  static String m4(company) => "Sponsored by ${company}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "btnAddLanguage": MessageLookupByLibrary.simpleMessage("Add a language"),
    "btnBackHome": MessageLookupByLibrary.simpleMessage("Back home"),
    "btnCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "btnCheckYourAnswers": MessageLookupByLibrary.simpleMessage(
      "Check your answers",
    ),
    "btnContinue": MessageLookupByLibrary.simpleMessage("Continue"),
    "btnContinueWithApple": MessageLookupByLibrary.simpleMessage(
      "Continue with Apple",
    ),
    "btnContinueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "btnDelete": MessageLookupByLibrary.simpleMessage("Delete"),
    "btnDeleteAccount": MessageLookupByLibrary.simpleMessage("Delete account"),
    "btnIAgreeToShare": MessageLookupByLibrary.simpleMessage(
      "I agree to share",
    ),
    "btnIDontAgree": MessageLookupByLibrary.simpleMessage("I don\'t agree"),
    "btnLogOut": MessageLookupByLibrary.simpleMessage("Log out"),
    "btnLogout": MessageLookupByLibrary.simpleMessage("Log out"),
    "btnNextQuestion": MessageLookupByLibrary.simpleMessage("Next question"),
    "btnOk": MessageLookupByLibrary.simpleMessage("OK"),
    "btnOpenLocation": MessageLookupByLibrary.simpleMessage("Open settings"),
    "btnRetry": MessageLookupByLibrary.simpleMessage("Retry"),
    "btnSave": MessageLookupByLibrary.simpleMessage("Save"),
    "btnSkipForNow": MessageLookupByLibrary.simpleMessage("Skip for now"),
    "btnStartAdventure": MessageLookupByLibrary.simpleMessage(
      "Start the adventure",
    ),
    "btnStartTheExercise": MessageLookupByLibrary.simpleMessage(
      "Start the exercise",
    ),
    "btnSubmit": MessageLookupByLibrary.simpleMessage("Submit"),
    "btnUpdate": MessageLookupByLibrary.simpleMessage("Update"),
    "btnYesIDid": MessageLookupByLibrary.simpleMessage("Yes, I did!"),
    "btnYesIUnderstood": MessageLookupByLibrary.simpleMessage(
      "Yes, I understood!",
    ),
    "consentAwareness": MessageLookupByLibrary.simpleMessage(
      "Consent awareness",
    ),
    "desPlaceZen": MessageLookupByLibrary.simpleMessage(
      "A calm space to relax, breathe, and feel better.",
    ),
    "desSuperCortex": MessageLookupByLibrary.simpleMessage(
      "Discover the incredible powers inside your body",
    ),
    "desSuperCourage": MessageLookupByLibrary.simpleMessage(
      "Discover the incredible powers inside your body",
    ),
    "errorCodeAccessTokenInvalid": MessageLookupByLibrary.simpleMessage(
      "Invalid access token",
    ),
    "errorCodeEmailAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Email already exists",
    ),
    "errorCodeEmailUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "Email not confirmed",
    ),
    "errorCodeInvalidAnswerData": MessageLookupByLibrary.simpleMessage(
      "Invalid answer data",
    ),
    "errorCodePasswordIncorrect": MessageLookupByLibrary.simpleMessage(
      "Incorrect password",
    ),
    "errorCodeUsernameAlreadyExists": MessageLookupByLibrary.simpleMessage(
      "Username already exists",
    ),
    "errorCodeZeroResults": MessageLookupByLibrary.simpleMessage(
      "No results found",
    ),
    "errorConfirmationTextDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "Confirmation text does not match",
    ),
    "errorSomethingWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "heroCount": m0,
    "hintTextEnterHospitalName": MessageLookupByLibrary.simpleMessage(
      "Enter the name of your hospital",
    ),
    "hintTextEnterYourAge": MessageLookupByLibrary.simpleMessage(
      "Enter your age",
    ),
    "hintTextEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Enter your email",
    ),
    "hintTextEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Enter your name",
    ),
    "hintTextFavoriteSinger": MessageLookupByLibrary.simpleMessage(
      "Favorite singer",
    ),
    "hintTextFavoriteSong": MessageLookupByLibrary.simpleMessage(
      "Favorite song",
    ),
    "hintTextHowFeeling": MessageLookupByLibrary.simpleMessage(
      "How are you feeling?",
    ),
    "messageErrorAgeMax": m1,
    "messageErrorAgeMin": m2,
    "messageErrorConfirmationPassword": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "messageErrorEmailInvalid": MessageLookupByLibrary.simpleMessage(
      "Invalid email",
    ),
    "messageErrorEmailUnconfirmed": MessageLookupByLibrary.simpleMessage(
      "Email not confirmed",
    ),
    "messageErrorInternalServerError": MessageLookupByLibrary.simpleMessage(
      "Internal server error",
    ),
    "messageErrorInvalidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Invalid phone number",
    ),
    "messageErrorLostConnect": MessageLookupByLibrary.simpleMessage(
      "Connection lost",
    ),
    "messageErrorNoInternetConnection": MessageLookupByLibrary.simpleMessage(
      "No internet connection. Please check your connection again.",
    ),
    "messageErrorNumberInvalid": MessageLookupByLibrary.simpleMessage(
      "Invalid number",
    ),
    "messageErrorOldPassword": MessageLookupByLibrary.simpleMessage(
      "Do not use old passwords",
    ),
    "messageErrorPasswordInvalid": MessageLookupByLibrary.simpleMessage(
      "Invalid password",
    ),
    "messageErrorPasswordMinLength": m3,
    "messageErrorPasswordRequire": MessageLookupByLibrary.simpleMessage(
      "Password is required",
    ),
    "messageErrorProcessFailed": MessageLookupByLibrary.simpleMessage(
      "Message processing failed",
    ),
    "messageErrorProcessingFailed": MessageLookupByLibrary.simpleMessage(
      "Processing failed. Please try again.",
    ),
    "messageErrorRequire": MessageLookupByLibrary.simpleMessage(
      "This value is required",
    ),
    "messageErrorUrlInvalid": MessageLookupByLibrary.simpleMessage(
      "Invalid URL",
    ),
    "messageNotificationsFound": MessageLookupByLibrary.simpleMessage(
      "No notifications found",
    ),
    "msgUpdateProfileSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Profile updated successfully",
    ),
    "titleAge": MessageLookupByLibrary.simpleMessage("Age"),
    "titleCardCourageDetail": MessageLookupByLibrary.simpleMessage(
      "Surgical treatment for severe or congenital conditions in children:",
    ),
    "titleLogout": MessageLookupByLibrary.simpleMessage("Log out"),
    "titleLogoutConfirm": MessageLookupByLibrary.simpleMessage(
      "Do you want to log out?",
    ),
    "titleName": MessageLookupByLibrary.simpleMessage("Name"),
    "titleNotification": MessageLookupByLibrary.simpleMessage("Notification"),
    "titleNotificationSetting": MessageLookupByLibrary.simpleMessage(
      "Notification setting",
    ),
    "titleParentEmail": MessageLookupByLibrary.simpleMessage("Parent Email"),
    "titleRoleMedical": MessageLookupByLibrary.simpleMessage(
      "Discovery of medical roles",
    ),
    "txtAISource": MessageLookupByLibrary.simpleMessage("AI Source"),
    "txtActorsOfYourStay": MessageLookupByLibrary.simpleMessage(
      "Who are the actors of your stay? Discover those who make your adventure even more special!",
    ),
    "txtAddLanguage": MessageLookupByLibrary.simpleMessage("Add a language"),
    "txtAiConversationLanguage": MessageLookupByLibrary.simpleMessage(
      "Language for AI Conversation",
    ),
    "txtAll": MessageLookupByLibrary.simpleMessage("All"),
    "txtAllowNotification": MessageLookupByLibrary.simpleMessage(
      "Allow notification",
    ),
    "txtAwareness": MessageLookupByLibrary.simpleMessage("Awareness"),
    "txtAwarenessOfConsent": MessageLookupByLibrary.simpleMessage(
      "Awareness of consent",
    ),
    "txtBedtimeStory": MessageLookupByLibrary.simpleMessage(
      "Close your eyes and listen to a calm story to drift away to the land of dreams.",
    ),
    "txtCalmStoryIntro": MessageLookupByLibrary.simpleMessage(
      "Close your eyes and listen to a calm story to fly away to the land of dreams.",
    ),
    "txtChooseAvatar": MessageLookupByLibrary.simpleMessage(
      "Choose your avatar",
    ),
    "txtChooseThemeStory": MessageLookupByLibrary.simpleMessage(
      "Choose the theme you prefer, little story explorer!",
    ),
    "txtChooseYourTheme": MessageLookupByLibrary.simpleMessage(
      "Choose the theme you prefer, little story explorer!",
    ),
    "txtCloseEyesAndRelax": MessageLookupByLibrary.simpleMessage(
      "Close your eyes and relax",
    ),
    "txtComplete": MessageLookupByLibrary.simpleMessage("Completed ✓"),
    "txtCompleted": MessageLookupByLibrary.simpleMessage("Completed"),
    "txtConfirmDeleteAccount": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to delete this account? All your data will be permanently removed.",
    ),
    "txtCongratulations": MessageLookupByLibrary.simpleMessage(
      "Congratulations",
    ),
    "txtConsentAwareness": MessageLookupByLibrary.simpleMessage(
      "Consent awareness",
    ),
    "txtCorrect": MessageLookupByLibrary.simpleMessage("Correct"),
    "txtCourageToday": MessageLookupByLibrary.simpleMessage(
      "Tap the things you did courageously today!",
    ),
    "txtDeleteAccount": MessageLookupByLibrary.simpleMessage("Delete account"),
    "txtDidIGetIt": MessageLookupByLibrary.simpleMessage(
      "Did I get it? Give me a big cheesy smile if you did!",
    ),
    "txtDidYouSleepWell": MessageLookupByLibrary.simpleMessage(
      "Did you sleep well?",
    ),
    "txtDiscover": MessageLookupByLibrary.simpleMessage("Discover"),
    "txtDoesItHurt": MessageLookupByLibrary.simpleMessage(
      "Does it hurt or is it just a bit uncomfortable?",
    ),
    "txtEmail": MessageLookupByLibrary.simpleMessage("Email"),
    "txtExcellentTravail": MessageLookupByLibrary.simpleMessage(
      "Excellent travail!",
    ),
    "txtFaux": MessageLookupByLibrary.simpleMessage("Faux"),
    "txtFavoriteActivity": MessageLookupByLibrary.simpleMessage(
      "Favorite activity",
    ),
    "txtFavoriteAnimal": MessageLookupByLibrary.simpleMessage(
      "Favorite animal",
    ),
    "txtFavoriteColor": MessageLookupByLibrary.simpleMessage("Favorite color"),
    "txtFavoriteSinger": MessageLookupByLibrary.simpleMessage(
      "Favorite singer",
    ),
    "txtFavoriteSong": MessageLookupByLibrary.simpleMessage("Favorite song"),
    "txtFavoriteSport": MessageLookupByLibrary.simpleMessage("Favorite sport"),
    "txtFeelHappy": MessageLookupByLibrary.simpleMessage("Feel happy"),
    "txtFindSomethingToLearn": MessageLookupByLibrary.simpleMessage(
      "Find something you want to learn",
    ),
    "txtFinishedToday": MessageLookupByLibrary.simpleMessage(
      "Did you finish this today?",
    ),
    "txtHappyThatsFantastic": MessageLookupByLibrary.simpleMessage(
      "Happy? That\'s fantastic !",
    ),
    "txtHelloSuperHero": MessageLookupByLibrary.simpleMessage(
      "Hello Super-hero, what’s your name?",
    ),
    "txtHeroHeadquarters": MessageLookupByLibrary.simpleMessage(
      "Where is your hero headquarters?",
    ),
    "txtHours": MessageLookupByLibrary.simpleMessage("hours"),
    "txtHoursShort": MessageLookupByLibrary.simpleMessage("h"),
    "txtHowAreYouFeelingToday": MessageLookupByLibrary.simpleMessage(
      "How are you feeling today?",
    ),
    "txtHowDoYouFeel": MessageLookupByLibrary.simpleMessage("How do you feel?"),
    "txtHowOldAreYou": MessageLookupByLibrary.simpleMessage("How old are you?"),
    "txtISleptBadly": MessageLookupByLibrary.simpleMessage("I slept badly"),
    "txtISleptWell": MessageLookupByLibrary.simpleMessage("I slept well"),
    "txtIWasAnxious": MessageLookupByLibrary.simpleMessage("I was anxious"),
    "txtIWasInPain": MessageLookupByLibrary.simpleMessage("I was in pain"),
    "txtIWasntSleepy": MessageLookupByLibrary.simpleMessage("I wasn’t sleepy"),
    "txtIfSleptBadlyCanYouTellMeWhy": MessageLookupByLibrary.simpleMessage(
      "If you slept badly, can you tell me why?",
    ),
    "txtImage": MessageLookupByLibrary.simpleMessage("Image"),
    "txtLangage": MessageLookupByLibrary.simpleMessage("Language"),
    "txtLanguage": MessageLookupByLibrary.simpleMessage("Language"),
    "txtLater": MessageLookupByLibrary.simpleMessage("later"),
    "txtLevel": MessageLookupByLibrary.simpleMessage("Level"),
    "txtLogin": MessageLookupByLibrary.simpleMessage("Log in"),
    "txtManageSystemNotifications": MessageLookupByLibrary.simpleMessage(
      "Manage system notifications",
    ),
    "txtMinutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "txtMinutesShort": MessageLookupByLibrary.simpleMessage("min"),
    "txtModifyInformation": MessageLookupByLibrary.simpleMessage(
      "Modify information",
    ),
    "txtMusic": MessageLookupByLibrary.simpleMessage("Music"),
    "txtMyFavorites": MessageLookupByLibrary.simpleMessage("My favorites"),
    "txtMyStories": MessageLookupByLibrary.simpleMessage("My stories"),
    "txtNoResultFound": MessageLookupByLibrary.simpleMessage(
      "No results found",
    ),
    "txtOnlySharedWithYourHospital": MessageLookupByLibrary.simpleMessage(
      "● Only shared with your hospital.",
    ),
    "txtOpenTranscript": MessageLookupByLibrary.simpleMessage(
      "Open the transcript",
    ),
    "txtPage": MessageLookupByLibrary.simpleMessage("Page"),
    "txtPain": MessageLookupByLibrary.simpleMessage("Pain"),
    "txtPainAwareness": MessageLookupByLibrary.simpleMessage("Pain awareness"),
    "txtPainVsDiscomfort": MessageLookupByLibrary.simpleMessage(
      "Pain vs discomfort",
    ),
    "txtPersonalInformation": MessageLookupByLibrary.simpleMessage(
      "Personal information",
    ),
    "txtPrivacyAndSecurity": MessageLookupByLibrary.simpleMessage(
      "(Privacy and Security):",
    ),
    "txtQuestion": MessageLookupByLibrary.simpleMessage("Question"),
    "txtQuestionnaire": MessageLookupByLibrary.simpleMessage("Questionnaire"),
    "txtQuiz": MessageLookupByLibrary.simpleMessage("Quiz"),
    "txtReadyToPlay": MessageLookupByLibrary.simpleMessage(
      "Ready to tickle your brain? Let\'s play and learn some cool things about your body!",
    ),
    "txtScaryText": MessageLookupByLibrary.simpleMessage(
      "It was scary… but I did it!",
    ),
    "txtSeconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "txtSecondsShort": MessageLookupByLibrary.simpleMessage("sec"),
    "txtSelected": MessageLookupByLibrary.simpleMessage("Selected"),
    "txtSentToParent": MessageLookupByLibrary.simpleMessage("Sent to parent"),
    "txtShareInfoWithHospital": MessageLookupByLibrary.simpleMessage(
      "Could we share some information with your hospital?",
    ),
    "txtShowPushNotification": MessageLookupByLibrary.simpleMessage(
      "Show push notification",
    ),
    "txtSilent": MessageLookupByLibrary.simpleMessage("Silent"),
    "txtSound": MessageLookupByLibrary.simpleMessage("Sound"),
    "txtSpeechRecognitionLanguage": MessageLookupByLibrary.simpleMessage(
      "Specifies what language (and dialect) the speech recognition will operate in.",
    ),
    "txtSponsoredBy": m4,
    "txtStarPoints": MessageLookupByLibrary.simpleMessage("Star points"),
    "txtStories": MessageLookupByLibrary.simpleMessage("Stories"),
    "txtStrongerThanYouThink": MessageLookupByLibrary.simpleMessage(
      "You are stronger than you think!",
    ),
    "txtSuperActivities": MessageLookupByLibrary.simpleMessage(
      "Super Activities",
    ),
    "txtSuperCortexQuiz": MessageLookupByLibrary.simpleMessage(
      "Super Cortex Quiz",
    ),
    "txtSuperCourage": MessageLookupByLibrary.simpleMessage("Super courage"),
    "txtSuperCourageHistory": MessageLookupByLibrary.simpleMessage(
      "History of Super Courage",
    ),
    "txtSystemLanguage": MessageLookupByLibrary.simpleMessage(
      "System Language",
    ),
    "txtTellMeHowYouFeelAndWhereItHurts": MessageLookupByLibrary.simpleMessage(
      "Tell me how you feel and where it hurts",
    ),
    "txtTellMeWhereItHurtsAndRate": MessageLookupByLibrary.simpleMessage(
      "Tell me where it hurts and rate it on a scale from 1 to 10, 1 is just a little and 10 is a lot",
    ),
    "txtToday": MessageLookupByLibrary.simpleMessage("Today"),
    "txtTotal": MessageLookupByLibrary.simpleMessage("Total"),
    "txtUncomfortable": MessageLookupByLibrary.simpleMessage("Uncomfortable"),
    "txtUnderstandPainVsDiscomfort": MessageLookupByLibrary.simpleMessage(
      "Now you understand the difference between pain and discomfort Now, let\'s do a little fun exercise to help you better distinguish them!",
    ),
    "txtWhatIsConsent": MessageLookupByLibrary.simpleMessage(
      "What is consent?",
    ),
    "txtWhoIsWho": MessageLookupByLibrary.simpleMessage("Who is who"),
    "txtYouGotItSwipeRight": MessageLookupByLibrary.simpleMessage(
      "You got it? Swipe right!",
    ),
    "txtYouSmiledToday": MessageLookupByLibrary.simpleMessage(
      "You smiled a lot today! What made you so happy?",
    ),
    "txtYouWon": MessageLookupByLibrary.simpleMessage("You won"),
    "txtYourBodyYourRules": MessageLookupByLibrary.simpleMessage(
      "Your body, your rules! Learn when to say \"no!\" like a boss.",
    ),
    "txtYourDataEncrypted": MessageLookupByLibrary.simpleMessage(
      "● Your data is encrypted and secure.",
    ),
    "txtZenSpace": MessageLookupByLibrary.simpleMessage("Zen Space"),
    "welcome": MessageLookupByLibrary.simpleMessage("Welcome"),
  };
}
