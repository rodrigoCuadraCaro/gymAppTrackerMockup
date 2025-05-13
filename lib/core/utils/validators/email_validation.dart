import 'package:formz/formz.dart';

enum validationError { empty, invalid }

class EmailFormz extends FormzInput<String, validationError> {
  const EmailFormz.pure() : super.pure('');
  const EmailFormz.dirty([super.value = '']) : super.dirty();

  static final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  validationError? validator(String? value) {
    if (value == '' || value == null) return validationError.empty;
    return emailRegExp.hasMatch(value) ? null : validationError.invalid;
  }
}
