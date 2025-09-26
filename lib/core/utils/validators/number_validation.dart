import 'package:formz/formz.dart';
import 'package:gym_crm/core/utils/validators/generic_validations.dart';

class DoubleFormz extends FormzInput<String, DoubleValidations> {
  const DoubleFormz.pure() : super.pure('');
  const DoubleFormz.dirty([super.value = '']) : super.dirty();

  @override
  DoubleValidations? validator(String value) {
    try {
      if (value.isEmpty) return DoubleValidations.empty;
      if (double.tryParse(value) == null) return DoubleValidations.notDouble;
      return null;
    } catch (e) {
      return DoubleValidations.invalid;
    }
  }
}

class IntegerFormz extends FormzInput<String, IntegerValidations> {
  const IntegerFormz.pure() : super.pure('');
  const IntegerFormz.dirty([super.value = '']) : super.dirty();

  @override
  IntegerValidations? validator(String value) {
    try {
      if (value.isEmpty) return IntegerValidations.empty;
      if (int.tryParse(value) == null) return IntegerValidations.notInteger;
      return null;
    } catch (e) {
      return IntegerValidations.invalid;
    }
  }
}
