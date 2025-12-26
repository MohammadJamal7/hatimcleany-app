import 'package:flutter/material.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';

class PrivacyPolicyDialog extends StatelessWidget {
  final VoidCallback onAccept;
  final VoidCallback? onDecline;

  const PrivacyPolicyDialog({
    required this.onAccept,
    this.onDecline,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(localizations?.translate('privacy_policy_title') ?? 'Privacy Policy'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              localizations?.translate('privacy_policy_content') ?? '',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      actions: [
        if (onDecline != null)
          TextButton(
            onPressed: onDecline,
            child: Text(
              localizations?.translate('decline') ?? 'Decline',
              style: const TextStyle(color: AppTheme.errorColor),
            ),
          ),
        ElevatedButton(
          onPressed: onAccept,
          child: Text(localizations?.translate('accept') ?? 'Accept'),
        ),
      ],
    );
  }
}

class BookingConfirmationDialog extends StatelessWidget {
  final String serviceName;
  final String date;
  final String time;
  final String address;
  final double totalPrice;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const BookingConfirmationDialog({
    required this.serviceName,
    required this.date,
    required this.time,
    required this.address,
    required this.totalPrice,
    required this.onConfirm,
    required this.onCancel,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(localizations?.translate('confirm_booking') ?? 'Confirm Booking'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow(
              context,
              'Service',
              serviceName,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              context,
              'Date',
              date,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              context,
              'Time',
              time,
            ),
            const SizedBox(height: 12),
            _buildDetailRow(
              context,
              'Address',
              address,
            ),
            const Divider(),
            _buildDetailRow(
              context,
              'Total',
              '\$${totalPrice.toStringAsFixed(2)}',
              isBold: true,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: Text(localizations?.translate('cancel') ?? 'Cancel'),
        ),
        ElevatedButton(
          onPressed: onConfirm,
          child: Text(localizations?.translate('confirm') ?? 'Confirm'),
        ),
      ],
    );
  }

  Widget _buildDetailRow(BuildContext context, String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

class ErrorDialog extends StatelessWidget {
  final String message;
  final VoidCallback onDismiss;

  const ErrorDialog({
    required this.message,
    required this.onDismiss,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(
        localizations?.translate('error') ?? 'Error',
        style: const TextStyle(color: AppTheme.errorColor),
      ),
      content: Text(message),
      actions: [
        ElevatedButton(
          onPressed: onDismiss,
          child: Text(localizations?.translate('ok') ?? 'OK'),
        ),
      ],
    );
  }
}

class SuccessDialog extends StatelessWidget {
  final String message;
  final VoidCallback onDismiss;

  const SuccessDialog({
    required this.message,
    required this.onDismiss,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(
        localizations?.translate('success') ?? 'Success',
        style: const TextStyle(color: AppTheme.successColor),
      ),
      content: Text(message),
      actions: [
        ElevatedButton(
          onPressed: onDismiss,
          child: Text(localizations?.translate('ok') ?? 'OK'),
        ),
      ],
    );
  }
}
