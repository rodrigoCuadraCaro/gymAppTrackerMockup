import 'package:formz/formz.dart';

enum validationError { empty, invalid }

class RutFormz extends FormzInput<String, validationError> {
  const RutFormz.pure() : super.pure('');
  const RutFormz.dirty([super.value = '']) : super.dirty();

  static final RegExp rutRegExp = RegExp(r'^\d{1,3}(\.\d{3})*-\d{1}$');

  @override
  validationError? validator(String value) {
    if (value.isEmpty) return validationError.empty;
    return rutRegExp.hasMatch(value) ? null : validationError.invalid;
  }
}
