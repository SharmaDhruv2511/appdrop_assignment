import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/page_model.dart';
import 'page_event.dart';
import 'page_state.dart';

class PageBloc extends Bloc<PageEvent, PageState> {
  PageBloc() : super(PageInitial()) {
    on<LoadPageData>(_onLoadPageData);
  }

  Future<void> _onLoadPageData(
    LoadPageData event,
    Emitter<PageState> emit,
  ) async {
    emit(PageLoading());
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      final String jsonString = await rootBundle.loadString(
        'assets/sample_page.json',
      );
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final pageModel = PageModel.fromJson(jsonData);

      emit(PageLoaded(pageModel));
    } catch (e) {
      emit(PageError('Failed to load page data: ${e.toString()}'));
    }
  }
}
