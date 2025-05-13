import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/transformers.dart';

mixin CallDebouncer {
  EventTransformer<E> debounceTransformer<E>(Duration duration) {
    return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
  }
}
