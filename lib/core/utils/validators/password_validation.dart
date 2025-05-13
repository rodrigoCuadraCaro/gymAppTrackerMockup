import 'package:formz/formz.dart';

enum validationError { empty, invalid }

class PasswordFormz extends FormzInput<String, validationError> {
  const PasswordFormz.pure() : super.pure('');
  const PasswordFormz.dirty([super.value = '']) : super.dirty();

  static final passwordRegExp = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
  );

  @override
  validationError? validator(String? value) {
    if (value == '' || value == null) return validationError.empty;
    return passwordRegExp.hasMatch(value) ? null : validationError.invalid;
  }
}
