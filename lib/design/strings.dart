/// User-facing text. Features import this file; they cannot import `app`.
abstract final class Strings {
  static const appName = 'muon';
  static const home = 'Home';
  static const circles = 'Circles';
  static const assistant = 'Assistant';
  static const settings = 'Settings';
  static const newMessage = 'New message';
  static const messagesChannelName = 'Messages';
  static const quietMessagesChannelName = 'Quiet messages';

  static const available = 'Available';
  static const quiet = 'Quiet';
  static const catchUp = 'Catch-up';
  static const dontDisturb = "Don't Disturb";
  static const newMessages = 'new messages';

  static const welcomeTagline = 'Private chats, in circles you choose.';

  /// The names in the Welcome picture, and of the starter circles.
  static const family = 'Family';
  static const friends = 'Friends';
  static const work = 'Work';
  static const others = 'Others';
  static const continueWithGoogle = 'Continue with Google';
  static const signInFailed = 'Could not sign in. Try again.';
  static const continueWithEmail = 'Continue with email';
  static const back = 'Back';
  static const emailTitle = 'What is your email?';
  static const emailBody =
      "We'll send you a six-digit code. If you're new, this also creates your "
      'account.';
  static const emailLabel = 'Email';
  static const sendCode = 'Send code';
  static const codeTitle = 'Enter the code we sent you';
  static const codeFieldLabel = 'Six-digit code';
  static const sendNewCode = 'Send a new code';
  static const continueLabel = 'Continue';
  static const useAnotherEmail = 'Use another email';
  static const invalidEmail = 'Enter a valid email address.';
  static const emailNotUsable = 'That email address cannot be used.';
  static const noConnection = "No connection. Try again when you're online.";
  static const tooManyTries = 'Too many tries. Wait a moment and try again.';
  static const codeNotSent = 'Could not send the code. Try again.';
  static const incompleteCode = 'Enter all six digits.';
  static const wrongCode =
      'That code is wrong or has expired. Check it, or ask for a new one.';
  static const usernameTitle = 'Choose your name and username';
  static const usernameBody =
      'People can only find you by your exact username.';
  static const nameLabel = 'Your name';
  static const nameHelp = 'Anyone who finds you sees this name.';
  static const nameMissing = 'Enter your name.';
  static const nameTooLong = 'Use 50 characters or fewer.';
  static const usernameLabel = 'Username';
  static const usernamePrefix = '@';
  static const usernameHelp =
      '3 to 24 characters: a to z, numbers and _. You can change it once '
      'every 90 days.';
  static const usernameInvalid =
      'Use 3 to 24 characters: only a to z, numbers and _.';
  static const accountNotCreated = 'Could not create your account. Try again.';
  static const accountOnAnotherPhone =
      'This account is on another phone. Moving it is not supported yet.';
  static const otherAccountOnThisPhone =
      'This phone holds another account. Sign out, then sign in with that one.';
  static const starterCirclesTitle = 'Start with a few circles';
  static const starterCirclesBody =
      'Each circle has its own rules and quiet hours. Nobody sees which circle '
      'they are in.';
  static const canSendEverything = 'Can send text, images, files and voice';
  static const canSendImagesAndFiles = 'Can send text, images and files';
  static const canSendTextOnly = 'Can send text only';
  static const circlesCanChange = 'You can rename, add or delete circles later.';
  static const mainCircleTitle = 'Which is your main circle?';
  static const mainCircleBody =
      "People you haven't added see your name and username. They see this "
      "circle's photo only if you make it public.";
  static const mainCircleCanChange = 'You can change this later.';
  static const circlesNotMade = 'Could not make your circles. Try again.';
  static const signOut = 'Sign out';
  static const notSupportedTitle = 'Not supported yet';
  static const notSupportedBody =
      'Your account is on another phone. Moving it to this one is not '
      'supported yet. Nothing changes on your other phone.';
  static const circlesIntro =
      'Each circle has its own profile, rules and quiet hours. Nobody sees '
      'which circle they are in.';
  static const newCircle = 'New circle';

  static const startUpFailedTitle = "muon can't open your chats";
  static const startUpFailedBody =
      'Nothing was deleted. Try again, or restart your phone.';
  static const tryAgain = 'Try again';

  static String usernameTaken(String username) =>
      "@$username isn't available. Try another one.";

  static String tooManyUsernameTries(int minutes) => minutes == 1
      ? 'Too many usernames tried. Try again in 1 minute.'
      : 'Too many usernames tried. Try again in $minutes minutes.';

  static String continueWithCircles(int count) =>
      count == 1 ? 'Continue with 1 circle' : 'Continue with $count circles';

  static String makeMainCircle(String name) => 'Make $name the main circle';

  static String codeSentTo(String email) => 'Six digits, sent to $email';

  static String newCodeIn(String time) =>
      'You can ask for a new code in $time';

  /// The line under a circle's name, such as "Quiet, 14 people".
  static String modeAndPeople(String mode, int people) =>
      people == 1 ? '$mode, 1 person' : '$mode, $people people';

  static String catchUpNextAt(String time) => 'Catch-up, next at $time';

  static String dontDisturbUntil(String time) => "Don't Disturb until $time";

  static const nameAndColour = 'Name and colour';
  static const circleName = 'Name';
  static const onlyYouSeeName = 'Only you see this name.';
  static const circleNameTooLong = 'Use 30 characters or fewer.';
  static const colour = 'Colour';
  static const ochre = 'Ochre';
  static const blue = 'Blue';
  static const violet = 'Violet';
  static const rose = 'Rose';
  static const grey = 'Grey';
  static const startsAvailable =
      'It starts on Available. You can set quiet hours next.';
  static const create = 'Create';
  static String createCircle(String name) => 'Create $name';

  static const moreOptions = 'More options';
  static const deleteCircle = 'Delete circle';
  static const rightNow = 'Right now';
  static const availableHelper = 'Arrives with sound';
  static const quietHelper = 'Arrives in silence';
  static const catchUpHelper = 'Arrives at set times';
  static const dontDisturbHelper = "Waits until you're back";
  static const theyCanSend = 'They can send';
  static const images = 'Images';
  static const files = 'Files';
  static const voiceNotes = 'Voice notes';
  static const theyCanSee = 'They can see';
  static const photoAndBio = 'Photo and bio';
  static const people = 'People';
  static const groups = 'Groups';
  static const nobodyHere = 'Nobody here yet';
  static const addSomeone = 'Add someone';
  static const changePhoto = 'Change photo';
  static const savingPhoto = 'Saving photo';
  static const cropPhoto = 'Crop photo';
  static const cropHint = 'Move and zoom to choose what shows';
  static const usePhoto = 'Use photo';
  static const photoNotOpened = 'Could not open that picture. Try another.';
  static const photoNotChanged = 'Could not change the photo. Try again.';
  static const bio = 'Bio';
  static const phoneNumber = 'Phone number';
  static const lastSeen = 'Last seen';
  static const whenTyping = "When I'm typing";
  static const whenRead = "When I've read a message";
  static const whenDontDisturbEnds = "When Don't Disturb ends";
  static const otherCirclesSeeNothing =
      "People in your other circles don't see any of this.";
  static const circleNotDeleted = 'Could not delete the circle. Try again.';

  static const profile = 'Profile';
  static const name = 'Name';
  static const notAdded = 'Not added';
  static const email = 'Email';
  static const usernameOnceEvery =
      'You can change your username once every 90 days.';
  static const whatPeopleSee = 'What people see';
  static const mainCircle = 'Main circle';
  static const showPhotoToEveryone = 'Show its photo to everyone';
  static const facesInCircles =
      'Each circle has its own photo and bio. Change them in Circles.';
  static const reachingYou = 'Reaching you';
  static const openMessaging = 'People who know my username can message me';
  static const app = 'App';
  static const appearance = 'Appearance';
  static const sameAsPhone = 'Same as phone';
  static const followsPhone = "Follows your phone's setting";
  static const light = 'Light';
  static const dark = 'Dark';
  static const save = 'Save';
  static const phoneHelp = 'Optional. Leave it empty to remove it.';
  static const phoneTooLong = 'Use 32 characters or fewer.';
  static const notSaved = 'Could not save. Try again.';

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June', 'July', //
    'August', 'September', 'October', 'November', 'December',
  ];

  /// A day without its year, such as "12 March".
  static String day(DateTime time) => '${time.day} ${_months[time.month - 1]}';

  static String usernameNextFrom(DateTime time) => 'Next from ${day(time)}.';

  static String usernameTooSoon(DateTime time) =>
      'You can change your username again from ${day(time)}.';

  static String yourProfile(String circle) =>
      'Your ${circle.toLowerCase()} profile';

  static String peopleIn(String circle) => 'People in $circle';

  static String peopleCanSee(String circle) => 'People in $circle can see';

  static String members(int count) =>
      count == 1 ? '1 member' : '$count members';

  static String deleteCircleQuestion(String circle) => 'Delete $circle?';

  /// Where what a circle holds should go. At least one count is above zero.
  static String chooseWhereTheyGo(int people, int groups) {
    final held = [
      if (people > 0) people == 1 ? '1 person' : '$people people',
      if (groups > 0) groups == 1 ? '1 group' : '$groups groups',
    ];
    final go = people + groups == 1 ? 'goes' : 'go';
    return "First choose where its ${held.join(' and ')} $go. "
        "They aren't told.";
  }

  static String whatIsDeleted(String circle) =>
      "Your chats stay. $circle's photo, bio and schedule are deleted and "
      "can't be recovered.";

  static String moveAndDelete(String target) => 'Move to $target and delete';

  static String deleteNamed(String circle) => 'Delete $circle';

  static String keepNamed(String circle) => 'Keep $circle';

  static String mainCircleStays(String circle) =>
      '$circle is your main circle. Choose another main circle first.';
}
