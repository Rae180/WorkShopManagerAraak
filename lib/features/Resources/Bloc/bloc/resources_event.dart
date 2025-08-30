part of 'resources_bloc.dart';

class ResourcesEvent {}

final class UpdatePriceTimeEvent extends ResourcesEvent {
  final int id;
  final String type;
  final String time;
  final String price;

  UpdatePriceTimeEvent(
      {required this.id,
      required this.type,
      required this.time,
      required this.price});
}

final class UpdateItemCountEvent extends ResourcesEvent {
  final int id;
  final String count;

  UpdateItemCountEvent({required this.id, required this.count});
}

final class UpdateRoomCountEvent extends ResourcesEvent {
  final int id;
  final String count;

  UpdateRoomCountEvent({required this.id, required this.count});
}

final class GetZeroItemRoomsEvent extends ResourcesEvent{}