import 'package:formz/formz.dart';
import 'package:gym_crm/core/utils/validators/generic_validations.dart';

class ShortTextFormz extends FormzInput<String, GenericValidations> {
  const ShortTextFormz.pure() : super.pure('');
  const ShortTextFormz.dirty([super.value = '']) : super.dirty();

  @override
  GenericValidations? validator(String value) {
    if (value.isEmpty) return GenericValidations.empty;
    if (value.length < 3) return GenericValidations.invalid;
    return null;
  }
}

class LongTextFormz extends FormzInput<String, GenericValidations> {
  const LongTextFormz.pure() : super.pure('');
  const LongTextFormz.dirty([super.value = '']) : super.dirty();

  @override
  GenericValidations? validator(String value) {
    if (value.isEmpty) return GenericValidations.empty;
    if (value.length < 10) return GenericValidations.invalid;
    return null;
  }
}
