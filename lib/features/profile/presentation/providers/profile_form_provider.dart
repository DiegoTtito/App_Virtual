import 'package:app_vcr/features/shared/infrastructure/inputs/inputs.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:formz/formz.dart';

//StateNotifierProvider

final profileFormProvider =
    StateNotifierProvider<ProfileFormNotifier, ProfileFormState>((ref) {
  return ProfileFormNotifier();
});

//Notifier

class ProfileFormNotifier extends StateNotifier<ProfileFormState> {
  ProfileFormNotifier() : super(ProfileFormState());

  initData(String username, String email, String phoneNumber,
      String documentNumber) {
    state = state.copyWith(
      username: Username.dirty(username),
      email: Email.dirty(email),
      phoneNumber: PhoneNumber.dirty(phoneNumber),
      documentNumber: DocumentNumber.dirty(documentNumber),
      isValid: Formz.validate([
        state.username,
        state.email,
        state.phoneNumber,
        state.documentNumber
      ]),
    );
  }

  onToggleEditData(bool isEditing) {
    state = state.copyWith(isEditing: isEditing);
  }

  onUsernameChange(String value) {
    final newUsername = Username.dirty(value);
    state = state.copyWith(
      username: newUsername,
      isValid: Formz.validate(
          [newUsername, state.email, state.phoneNumber, state.documentNumber]),
    );
  }

  onEmailChange(String value) {
    final newEmail = Email.dirty(value);
    state = state.copyWith(
      email: newEmail,
      isValid: Formz.validate(
          [newEmail, state.username, state.phoneNumber, state.documentNumber]),
    );
  }

  onPhoneNumberChange(String value) {
    final newPhoneNumber = PhoneNumber.dirty(value);
    state = state.copyWith(
      phoneNumber: newPhoneNumber,
      isValid: Formz.validate(
          [newPhoneNumber, state.email, state.username, state.documentNumber]),
    );
  }

  onDocumentNumberChange(String value) {
    final newDocumenChange = DocumentNumber.dirty(value);
    state = state.copyWith(
      documentNumber: newDocumenChange,
      isValid: Formz.validate(
          [newDocumenChange, state.username, state.email, state.phoneNumber]),
    );
  }

  onFormSubmit(String userId) async {
    state = state.copyWith(
      username: Username.dirty(state.username.value),
      email: Email.dirty(state.email.value),
      phoneNumber: PhoneNumber.dirty(state.phoneNumber.value),
      documentNumber: DocumentNumber.dirty(state.documentNumber.value),
      isValid: Formz.validate([
        state.username,
        state.email,
        state.phoneNumber,
        state.documentNumber
      ]),
    );

    if (!state.isValid) return;
    state = state.copyWith(isPosting: true);
    await Future.delayed(const Duration(seconds: 3));
    state = state.copyWith(isPosting: false);
  }
}

//State
class ProfileFormState {
  final bool isPosting;
  final bool isValid;
  final Username username;
  final Email email;
  final PhoneNumber phoneNumber;
  final DocumentNumber documentNumber;
  final bool isEditing;

  ProfileFormState({
    this.isPosting = false,
    this.isEditing = false,
    this.isValid = false,
    this.username = const Username.pure(),
    this.email = const Email.pure(),
    this.phoneNumber = const PhoneNumber.pure(),
    this.documentNumber = const DocumentNumber.pure(),
  });

  ProfileFormState copyWith({
    bool? isPosting,
    bool? isValid,
    Username? username,
    Email? email,
    PhoneNumber? phoneNumber,
    DocumentNumber? documentNumber,
    bool? isEditing,
  }) =>
      ProfileFormState(
        isPosting: isPosting ?? this.isPosting,
        isValid: isValid ?? this.isValid,
        username: username ?? this.username,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        documentNumber: documentNumber ?? this.documentNumber,
        isEditing: isEditing ?? this.isEditing,
      );

  @override
  String toString() {
    return """
    ProfileFormState:
      isPosting: $isPosting
      isValid: $isValid
      username: $username
      email: $email
      phoneNumber: $phoneNumber
      documentNumber: $documentNumber,
      hasChanges: $isEditing
""";
  }
}
