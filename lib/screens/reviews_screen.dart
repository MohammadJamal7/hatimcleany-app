import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/widgets/index.dart';
import 'package:hatimcleany/services/index.dart';

class ReviewsScreen extends StatefulWidget {
  final String serviceId;

  const ReviewsScreen({required this.serviceId, Key? key}) : super(key: key);

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
    // Cache for userId to name
    final Map<String, String> _userNames = {};

    Future<String> _getUserName(String userId) async {
      if (_userNames.containsKey(userId)) {
        return _userNames[userId]!;
      }
      try {
        final supabaseService = SupabaseService();
        final profile = await supabaseService.getUserProfile(userId);
        final name = profile['name'] ?? userId;
        _userNames[userId] = name;
        return name;
      } catch (e) {
        return userId;
      }
    }
  late TextEditingController _commentController;
  int _selectedRating = 5;

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
    context.read<ReviewBloc>().add(
      FetchServiceReviewsEvent(serviceId: widget.serviceId),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview() {
    if (_commentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a comment')),
      );
      return;
    }

    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to leave a review')),
      );
      return;
    }
    final review = Review(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: authState.userId,
      serviceId: widget.serviceId,
      rating: _selectedRating,
      comment: _commentController.text,
      createdAt: DateTime.now(),
    );

    context.read<ReviewBloc>().add(SubmitReviewEvent(review: review));
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('ratings') ?? 'Ratings & Reviews'),
      ),
      body: Column(
        children: [
          // Review Form
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations?.translate('rate_service') ??
                          'Rate This Service',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    RatingBar.builder(
                      initialRating: _selectedRating.toDouble(),
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: false,
                      itemCount: 5,
                      itemSize: 40,
                      itemBuilder: (context, _) => const Icon(
                        Icons.star,
                        color: AppTheme.alertColor,
                      ),
                      onRatingUpdate: (rating) {
                        setState(() {
                          _selectedRating = rating.toInt();
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        labelText: localizations?.translate('your_review') ??
                            'Your Review',
                        hintText: localizations?.translate('share_experience') ?? 'Share your experience',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      maxLines: 4,
                    ),
                    const SizedBox(height: 16),
                    BlocListener<ReviewBloc, ReviewState>(
                      listener: (context, state) {
                        if (state is ReviewSubmitted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                localizations?.translate(
                                  'review_submitted',
                                ) ??
                                    'Thank you for your review!',
                              ),
                            ),
                          );
                          _commentController.clear();
                          setState(() {
                            _selectedRating = 5;
                          });
                          context.read<ReviewBloc>().add(
                            FetchServiceReviewsEvent(serviceId: widget.serviceId),
                          );
                        } else if (state is ReviewError) {
                          showDialog(
                            context: context,
                            builder: (_) => ErrorDialog(
                              message: state.message,
                              onDismiss: () => Navigator.pop(context),
                            ),
                          );
                        }
                      },
                      child: BlocBuilder<ReviewBloc, ReviewState>(
                        builder: (context, state) {
                          return CustomButton(
                            label: localizations?.translate(
                              'submit_review',
                            ) ??
                                'Submit Review',
                            onPressed: _submitReview,
                            isLoading: state is ReviewLoading,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Reviews List
          Expanded(
            child: BlocBuilder<ReviewBloc, ReviewState>(
              builder: (context, state) {
                if (state is ReviewLoading && state is! ReviewSubmitted) {
                  return const LoadingWidget();
                } else if (state is ReviewError) {
                  return EmptyStateWidget(
                    message: state.message,
                    onRetry: () {
                      context.read<ReviewBloc>().add(
                        FetchServiceReviewsEvent(serviceId: widget.serviceId),
                      );
                    },
                  );
                } else if (state is ReviewLoaded) {
                  if (state.reviews.isEmpty) {
                    return EmptyStateWidget(
                      message: 'No reviews yet',
                      icon: Icons.rate_review,
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.reviews.length,
                    itemBuilder: (context, index) {
                      final review = state.reviews[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // User image
                              const CircleAvatar(
                                radius: 24,
                                child: Icon(Icons.person, size: 28),
                              ),
                              const SizedBox(width: 16),
                              // Name, rating, and review
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        FutureBuilder<String>(
                                          future: _getUserName(review.userId),
                                          builder: (context, snapshot) {
                                            final name = snapshot.data ?? '';
                                            return Text(
                                              name,
                                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                            );
                                          },
                                        ),
                                        const SizedBox(width: 12),
                                        RatingBarIndicator(
                                          rating: review.rating.toDouble(),
                                          itemBuilder: (context, _) => const Icon(
                                            Icons.star,
                                            color: AppTheme.alertColor,
                                          ),
                                          itemCount: 5,
                                          itemSize: 16,
                                          direction: Axis.horizontal,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          '${review.rating}/5',
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      review.comment,
                                      style: Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }
}
