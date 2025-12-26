import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/widgets/index.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final CleaningService service;

  const ServiceDetailsScreen({required this.service, Key? key}) : super(key: key);

  String _getServiceName(BuildContext context) {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'ar' && service.nameAr != null) {
      return service.nameAr!;
    }
    return service.name;
  }

  String _getServiceDescription(BuildContext context) {
    final locale = Localizations.localeOf(context);
    if (locale.languageCode == 'ar' && service.descriptionAr != null) {
      return service.descriptionAr!;
    }
    return service.description;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('service_details') ?? 'Service Details'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image
            Container(
              height: 250,
              color: AppTheme.lightGrayColor,
              child: service.imageUrl != null
                  ? Image.network(
                      service.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image, size: 100),
                    )
                  : const Icon(Icons.cleaning_services, size: 100),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          _getServiceName(context),
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'JOD ${service.price.toStringAsFixed(2)}',
                            style:
                                Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: AppTheme.accentColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                          ),
                          Text(
                            'per service',
                            style:
                                Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Rating
                  Row(
                    children: [
                      RatingBarIndicator(
                        rating: service.averageRating?.toDouble() ?? 0.0,
                        itemBuilder: (context, index) => const Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                        itemCount: 5,
                        itemSize: 20,
                        unratedColor: Colors.grey.shade300,
                        direction: Axis.horizontal,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${service.averageRating?.toStringAsFixed(1) ?? '0.0'} (${service.reviewCount} reviews)',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Duration
                  _buildInfoSection(
                    context,
                    Icons.schedule,
                    localizations?.translate('duration') ?? 'Duration',
                    '${service.durationMinutes} ' + (localizations?.translate('minutes') ?? 'minutes'),
                  ),
                  const SizedBox(height: 16),

                  // Category
                  _buildInfoSection(
                    context,
                    Icons.category,
                    'Category',
                    service.category,
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    localizations?.translate('description') ?? 'Description',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getServiceDescription(context),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),

                  // Book Now Button
                  CustomButton(
                    label:
                        localizations?.translate('book_now') ?? 'Book Now',
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        '/booking',
                        arguments: service,
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  // View Reviews
                  CustomButton(
                    label: localizations?.translate('ratings') ??
                        'Ratings & Reviews',
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        '/reviews',
                        arguments: service.id,
                      );
                    },
                    isOutlined: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ],
        ),
      ],
    );
  }
}
