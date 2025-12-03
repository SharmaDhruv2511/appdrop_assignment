import 'package:equatable/equatable.dart';
import '../../models/page_model.dart';

abstract class PageState extends Equatable {
  const PageState();

  @override
  List<Object?> get props => [];
}

class PageInitial extends PageState {}

class PageLoading extends PageState {}

class PageLoaded extends PageState {
  final PageModel pageModel;

  const PageLoaded(this.pageModel);

  @override
  List<Object?> get props => [pageModel];
}

class PageError extends PageState {
  final String message;

  const PageError(this.message);

  @override
  List<Object?> get props => [message];
}
