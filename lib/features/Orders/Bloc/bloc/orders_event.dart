part of 'orders_bloc.dart';

class OrdersEvent {}

final class FinishOrdersEvent extends OrdersEvent {
  final int id;

  FinishOrdersEvent({required this.id});
}

final class GetOrdersEvent extends OrdersEvent {}
