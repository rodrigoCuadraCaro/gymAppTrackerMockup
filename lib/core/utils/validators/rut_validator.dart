import 'package:formz/formz.dart';
import 'package:gym_crm/core/utils/validators/generic_validations.dart';

class RutFormz extends FormzInput<String, GenericValidations> {
  const RutFormz.pure() : super.pure('');
  const RutFormz.dirty([super.value = '']) : super.dirty();

  static final RegExp rutRegExp = RegExp(r'^\d{1,3}(\.\d{3})*-\d{1}$');

  @override
  GenericValidations? validator(String value) {
    if (value.isEmpty) return GenericValidations.empty;
    return rutRegExp.hasMatch(value) ? null : GenericValidations.invalid;
  }
}
