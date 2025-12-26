import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/services/index.dart';

// Events
abstract class ServiceEvent extends Equatable {
  const ServiceEvent();

  @override
  List<Object> get props => [];
}

class FetchServicesEvent extends ServiceEvent {
  const FetchServicesEvent();
}

class FetchServicesByCategoryEvent extends ServiceEvent {
  final String category;

  const FetchServicesByCategoryEvent({required this.category});

  @override
  List<Object> get props => [category];
}

class AddServiceEvent extends ServiceEvent {
  final CleaningService service;

  const AddServiceEvent({required this.service});

  @override
  List<Object> get props => [service];
}

class UpdateServiceEvent extends ServiceEvent {
  final String serviceId;
  final CleaningService service;

  const UpdateServiceEvent({required this.serviceId, required this.service});

  @override
  List<Object> get props => [serviceId, service];
}

class DeleteServiceEvent extends ServiceEvent {
  final String serviceId;

  const DeleteServiceEvent({required this.serviceId});

  @override
  List<Object> get props => [serviceId];
}

// States
abstract class ServiceState extends Equatable {
  const ServiceState();

  @override
  List<Object> get props => [];
}

class ServiceInitial extends ServiceState {
  const ServiceInitial();
}

class ServiceLoading extends ServiceState {
  const ServiceLoading();
}

class ServiceLoaded extends ServiceState {
  final List<CleaningService> services;

  const ServiceLoaded({required this.services});

  @override
  List<Object> get props => [services];
}

class ServiceError extends ServiceState {
  final String message;

  const ServiceError({required this.message});

  @override
  List<Object> get props => [message];
}

// BLoC
class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final SupabaseService supabaseService;

  ServiceBloc({required this.supabaseService}) : super(const ServiceInitial()) {
    on<FetchServicesEvent>(_onFetchServices);
    on<FetchServicesByCategoryEvent>(_onFetchServicesByCategory);
    on<AddServiceEvent>(_onAddService);
    on<UpdateServiceEvent>(_onUpdateService);
    on<DeleteServiceEvent>(_onDeleteService);
  }

  Future<void> _onFetchServices(FetchServicesEvent event, Emitter<ServiceState> emit) async {
    emit(const ServiceLoading());
    try {
      final services = await supabaseService.getServices();
      emit(ServiceLoaded(services: services));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }

  Future<void> _onFetchServicesByCategory(
    FetchServicesByCategoryEvent event,
    Emitter<ServiceState> emit,
  ) async {
    emit(const ServiceLoading());
    try {
      final services = await supabaseService.getServicesByCategory(event.category);
      emit(ServiceLoaded(services: services));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }

  Future<void> _onAddService(AddServiceEvent event, Emitter<ServiceState> emit) async {
    emit(const ServiceLoading());
    try {
      await supabaseService.addService(event.service);
      final services = await supabaseService.getServices();
      emit(ServiceLoaded(services: services));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }

  Future<void> _onUpdateService(UpdateServiceEvent event, Emitter<ServiceState> emit) async {
    emit(const ServiceLoading());
    try {
      await supabaseService.updateService(event.serviceId, event.service);
      final services = await supabaseService.getServices();
      emit(ServiceLoaded(services: services));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }

  Future<void> _onDeleteService(DeleteServiceEvent event, Emitter<ServiceState> emit) async {
    emit(const ServiceLoading());
    try {
      await supabaseService.deleteService(event.serviceId);
      final services = await supabaseService.getServices();
      emit(ServiceLoaded(services: services));
    } catch (e) {
      emit(ServiceError(message: e.toString()));
    }
  }
}
