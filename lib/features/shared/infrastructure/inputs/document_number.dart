import 'package:formz/formz.dart';

enum DocumentNumberError { empty, invalid }

class DocumentNumber extends FormzInput<String, DocumentNumberError> {
  const DocumentNumber.pure() : super.pure('');

  const DocumentNumber.dirty(String value) : super.dirty(value);

  String? get errorMessage {
    if (isValid || isPure) return null;

    if (error == DocumentNumberError.empty) return 'El campo es requerido';
    if (error == DocumentNumberError.invalid) {
      return 'El numero de documento no es válido';
    }

    return null;
  }

  @override
  DocumentNumberError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return DocumentNumberError.empty;
    if (value.length < 5) {
      return DocumentNumberError.invalid;
    }
    return null;
  }
}
