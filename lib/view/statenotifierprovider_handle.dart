//state notifier provider
//state=>class
//notifier=>stateNotifier(class)
//provider=>variable of stateNotifierProvider

import 'package:flutter_riverpod/flutter_riverpod.dart';

//provider => variable that we will use in the UI
final searchProvider = StateNotifierProvider<SearchNotifier, MultipleState>((
  ref,
) {
  return SearchNotifier();
});

//Notifier=> stateNotifier that hold the logic
class SearchNotifier extends StateNotifier<MultipleState> {
  SearchNotifier() : super(MultipleState(search: "", isChange: false));

  void search(String query) {
    state = state.copyWith(search: query);
  }

  void isChange(bool query) {
    state = state.copyWith(isChange: query);
  }
}

//state => a class that  we have use the state
class MultipleState {
  final String search;
  final bool isChange;

  MultipleState({required this.search, required this.isChange});

  MultipleState copyWith({String? search, bool? isChange}) {
    return MultipleState(
      search: search ?? this.search,
      isChange: isChange ?? this.isChange,
    );
  }
}
