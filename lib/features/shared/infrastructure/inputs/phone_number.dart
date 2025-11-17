import 'package:formz/formz.dart';

enum PhoneNumberError { empty, invalid }

class PhoneNumber extends FormzInput<String, PhoneNumberError> {
  const PhoneNumber.pure() : super.pure('');

  const PhoneNumber.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;

    if (error == PhoneNumberError.empty) return 'El campo es requerido';
    if (error == PhoneNumberError.invalid) return 'El celular no es válido';

    return null;
  }

  @override
  PhoneNumberError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return PhoneNumberError.empty;
    if (value.length < 9) {
      return PhoneNumberError.invalid;
    }
    return null;
  }
}
