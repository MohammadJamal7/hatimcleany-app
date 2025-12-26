import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/services/index.dart';

// Events
abstract class ReviewEvent extends Equatable {
  const ReviewEvent();

  @override
  List<Object> get props => [];
}

class SubmitReviewEvent extends ReviewEvent {
  final Review review;

  const SubmitReviewEvent({required this.review});

  @override
  List<Object> get props => [review];
}

class FetchServiceReviewsEvent extends ReviewEvent {
  final String serviceId;

  const FetchServiceReviewsEvent({required this.serviceId});

  @override
  List<Object> get props => [serviceId];
}

// States
abstract class ReviewState extends Equatable {
  const ReviewState();

  @override
  List<Object> get props => [];
}

class ReviewInitial extends ReviewState {
  const ReviewInitial();
}

class ReviewLoading extends ReviewState {
  const ReviewLoading();
}

class ReviewLoaded extends ReviewState {
  final List<Review> reviews;

  const ReviewLoaded({required this.reviews});

  @override
  List<Object> get props => [reviews];
}

class ReviewSubmitted extends ReviewState {
  final Review review;

  const ReviewSubmitted({required this.review});

  @override
  List<Object> get props => [review];
}

class ReviewError extends ReviewState {
  final String message;

  const ReviewError({required this.message});

  @override
  List<Object> get props => [message];
}

// BLoC
class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  final SupabaseService supabaseService;

  ReviewBloc({required this.supabaseService}) : super(const ReviewInitial()) {
    on<SubmitReviewEvent>(_onSubmitReview);
    on<FetchServiceReviewsEvent>(_onFetchServiceReviews);
  }

  Future<void> _onSubmitReview(SubmitReviewEvent event, Emitter<ReviewState> emit) async {
    emit(const ReviewLoading());
    try {
      final review = await supabaseService.submitReview(event.review);
      emit(ReviewSubmitted(review: review));
    } catch (e) {
      emit(ReviewError(message: e.toString()));
    }
  }

  Future<void> _onFetchServiceReviews(FetchServiceReviewsEvent event, Emitter<ReviewState> emit) async {
    emit(const ReviewLoading());
    try {
      final reviews = await supabaseService.getServiceReviews(event.serviceId);
      emit(ReviewLoaded(reviews: reviews));
    } catch (e) {
      emit(ReviewError(message: e.toString()));
    }
  }
}
