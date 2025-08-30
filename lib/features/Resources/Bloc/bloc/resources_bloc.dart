import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:start/core/api_service/base_Api_service.dart';
import 'package:start/core/api_service/base_repo.dart';
import 'package:start/core/constants/api_constants.dart';
import 'package:start/core/errors/failures.dart';
import 'package:start/features/Resources/Models/ZeroItemsRooms.dart';

part 'resources_event.dart';
part 'resources_state.dart';

class ResourcesBloc extends Bloc<ResourcesEvent, ResourcesState> {
  final BaseApiService client;
  ResourcesBloc({required this.client}) : super(ResourcesInitial()) {
    on<GetZeroItemRoomsEvent>(((event, emit) async {
      final result = await BaseRepo.repoRequest(request: () async {
        final response =
            await client.getRequestAuth(url: ApiConstants.getitems);
        final data = jsonDecode(response.body);
        final pros = ZeroItemsRooms.fromJson(data);
        return pros;
      });
      result.fold((f) {
        emit(_mapFailureToState(f));
      }, (responseData) {
        emit(GetResourcesSuccess(resources: responseData));
      });
    }));
    on<UpdateRoomCountEvent>(((event, emit) async {
      final result = await BaseRepo.repoRequest(request: () async {
        final response = await client.postRequestAuth(
            url: ApiConstants.updatroomC + event.id.toString(),
            jsonBody: {"count": event.count});
        return response;
      });
      result.fold((f) {
        emit(_mapFailureToState(f));
      }, (responseData) {
        emit(UpdateRoomCountSuccess());
      });
    }));

    on<UpdateItemCountEvent>(((event, emit) async {
      final result = await BaseRepo.repoRequest(request: () async {
        final response = await client.postRequestAuth(
            url: ApiConstants.updatitemC + event.id.toString(),
            jsonBody: {"count": event.count});
        return response;
      });
      result.fold((f) {
        emit(_mapFailureToState(f));
      }, (responseData) {
        emit(UpdateItemCountSuccess());
      });
    }));
    on<UpdatePriceTimeEvent>((event, emit) async {
      final result = await BaseRepo.repoRequest(request: () async {
        final response = await client.putRequestAuth(
            url: '${ApiConstants.updateprice}${event.type}/${event.id}',
            jsonBody: {
              "price": event.price,
              "time": event.time,
            });
        return response;
      });
      result.fold((f) {
        emit(_mapFailureToState(f));
      }, (responseData) {
        emit(UpdatePriceTimeSuccess());
      });
    });
  }
  _mapFailureToState(Failure f) {
    switch (f.runtimeType) {
      case OfflineFailure:
        return ResourcesError(message: 'No internet');

      case NetworkErrorFailure:
        return ResourcesError(
          message: (f as NetworkErrorFailure).message,
        );

      default:
        return ResourcesError(
          message: 'Error',
        );
    }
  }
}
