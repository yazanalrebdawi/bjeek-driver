import 'package:equatable/equatable.dart';

abstract class AppEvents extends Equatable{}

class GetCurrentDriverEvent extends AppEvents{
  @override
  List<Object?> get props => [];
}