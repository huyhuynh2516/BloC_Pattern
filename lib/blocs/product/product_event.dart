
import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadProducts extends ProductEvent {}

class FilterProducts extends ProductEvent {
  final String category;
  FilterProducts({required this.category});

  @override
  List<Object?> get props => [category];
}
