import 'package:formz/formz.dart';

enum validationError { empty, invalid }

class ShortTextFormz extends FormzInput<String, validationError> {
  const ShortTextFormz.pure() : super.pure('');
  const ShortTextFormz.dirty([super.value = '']) : super.dirty();

  @override
  validationError? validator(String value) {
    if (value.isEmpty) return validationError.empty;
    if (value.length < 3) return validationError.invalid;
    return null;
  }
}

class LongTextFormz extends FormzInput<String, validationError> {
  const LongTextFormz.pure() : super.pure('');
  const LongTextFormz.dirty([super.value = '']) : super.dirty();

  @override
  validationError? validator(String value) {
    if (value.isEmpty) return validationError.empty;
    if (value.length < 10) return validationError.invalid;
    return null;
  }
}
