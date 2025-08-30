part of 'orders_bloc.dart';

class OrdersState {}

final class OrdersInitial extends OrdersState {}

final class OrdersLoading extends OrdersState {}

final class GetOrdersSuccess extends OrdersState {
  final OrdersModel orders;

  GetOrdersSuccess({required this.orders});
}

final class FinishOrderSuccess extends OrdersState {}

final class OrdersError extends OrdersState {
  final String message;

  OrdersError({required this.message});
}
