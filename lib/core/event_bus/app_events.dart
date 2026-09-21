abstract class AppEvent {
  const AppEvent();
}

class UserLoggedInEvent extends AppEvent {
  const UserLoggedInEvent();
}

class UserLoggedOutEvent extends AppEvent {
  const UserLoggedOutEvent();
}

class LanguageChangedEvent extends AppEvent {
  final String languageCode;

  const LanguageChangedEvent(this.languageCode);
}
