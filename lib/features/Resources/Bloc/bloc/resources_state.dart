part of 'resources_bloc.dart';

class ResourcesState {}

final class ResourcesInitial extends ResourcesState {}

final class ResourcesLoding extends ResourcesState {}

final class GetResourcesSuccess extends ResourcesState {
  final ZeroItemsRooms resources;

  GetResourcesSuccess({required this.resources});
}

final class UpdatePriceTimeSuccess extends ResourcesState {}

final class UpdateItemCountSuccess extends ResourcesState {}

final class UpdateRoomCountSuccess extends ResourcesState {}

final class ResourcesError extends ResourcesState {
  final String message;

  ResourcesError({required this.message});
}
