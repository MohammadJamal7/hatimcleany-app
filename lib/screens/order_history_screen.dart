import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/widgets/index.dart';
import 'package:hatimcleany/services/index.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({Key? key}) : super(key: key);

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  final Map<String, String> _serviceNameCache = {};

  @override
  void initState() {
    super.initState();
    // Fetch user bookings
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticated) {
      context.read<BookingBloc>().add(
        FetchUserBookingsEvent(userId: authState.userId),
      );
    }
  }

  Future<String> _getServiceName(String serviceId) async {
    if (_serviceNameCache.containsKey(serviceId)) {
      return _serviceNameCache[serviceId]!;
    }
    try {
      final supabaseService = SupabaseService();
      final service = await supabaseService.getServiceById(serviceId);
      _serviceNameCache[serviceId] = service.name;
      return service.name;
    } catch (e) {
      return 'Unknown Service';
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('order_history') ?? 'Order History'),
      ),
      body: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const LoadingWidget();
          } else if (state is BookingError) {
            return EmptyStateWidget(
              message: state.message,
              onRetry: () {
                context.read<BookingBloc>().add(
                  const FetchUserBookingsEvent(userId: 'current_user_id'),
                );
              },
            );
          } else if (state is BookingLoaded) {
            if (state.bookings.isEmpty) {
              return EmptyStateWidget(
                message:
                    localizations?.translate('no_orders') ?? 'No orders yet',
                icon: Icons.shopping_bag,
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.bookings.length,
              itemBuilder: (context, index) {
                final booking = state.bookings[index];
                return FutureBuilder<String>(
                  future: _getServiceName(booking.serviceId),
                  builder: (context, snapshot) {
                    final serviceName = snapshot.data ?? 'Service Name';
                    return BookingItemCard(
                      booking: booking,
                      serviceName: serviceName,
                      onTap: () {
                        // Navigate to booking details
                      },
                    );
                  },
                );
              },
            );
          }

          return EmptyStateWidget(
            message:
                localizations?.translate('no_orders') ?? 'No orders yet',
            icon: Icons.shopping_bag,
          );
        },
      ),
    );
  }
}
