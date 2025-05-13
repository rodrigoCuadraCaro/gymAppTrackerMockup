import 'package:formz/formz.dart';

enum validationError {
  empty,
  invalid,
  notPositive,
  notInteger,
  notDouble,
  notNegative,
}

class DoubleFormz extends FormzInput<String, validationError> {
  const DoubleFormz.pure() : super.pure('');
  const DoubleFormz.dirty([super.value = '']) : super.dirty();

  @override
  validationError? validator(String value) {
    try {
      if (value.isEmpty) return validationError.empty;
      if (double.tryParse(value) == null) return validationError.notDouble;
      return null;
    } catch (e) {
      return validationError.invalid;
    }
  }
}

class IntegerFormz extends FormzInput<String, validationError> {
  const IntegerFormz.pure() : super.pure('');
  const IntegerFormz.dirty([super.value = '']) : super.dirty();

  @override
  validationError? validator(String value) {
    try {
      if (value.isEmpty) return validationError.empty;
      if (int.tryParse(value) == null) return validationError.notInteger;
      return null;
    } catch (e) {
      return validationError.invalid;
    }
  }
}

class PositiveIntegerFormz extends FormzInput<String, validationError> {
  const PositiveIntegerFormz.pure() : super.pure('');
  const PositiveIntegerFormz.dirty([super.value = '']) : super.dirty();

  @override
  validationError? validator(String value) {
    try {
      if (value.isEmpty) return validationError.empty;
      if (int.tryParse(value) == null) return validationError.notInteger;
      if (int.parse(value) < 0) return validationError.notPositive;
      return null;
    } catch (e) {
      return validationError.invalid;
    }
  }
}

class PositiveDoubleFormz extends FormzInput<String, validationError> {
  const PositiveDoubleFormz.pure() : super.pure('');
  const PositiveDoubleFormz.dirty([super.value = '']) : super.dirty();

  @override
  validationError? validator(String value) {
    try {
      if (value.isEmpty) return validationError.empty;
      if (double.tryParse(value) == null) return validationError.notDouble;
      if (double.parse(value) < 0) return validationError.notPositive;
      return null;
    } catch (e) {
      return validationError.invalid;
    }
  }
}
