import 'package:flutter/material.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';

class PrivacyPolicyDialog extends StatefulWidget {
  final VoidCallback onAccept;
  final VoidCallback? onDecline;

  const PrivacyPolicyDialog({
    required this.onAccept,
    this.onDecline,
    Key? key,
  }) : super(key: key);

  @override
  State<PrivacyPolicyDialog> createState() => _PrivacyPolicyDialogState();
}

class _PrivacyPolicyDialogState extends State<PrivacyPolicyDialog> {
  late String _currentLanguage;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _currentLanguage = Localizations.localeOf(context).languageCode;
  }

  void _changeLanguage(String languageCode) {
    setState(() {
      _currentLanguage = languageCode;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get localizations for the current language
    final locale = Locale(_currentLanguage);
    final localizations = AppLocalizations(locale);
    localizations.load();

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Header with Language Toggle
          Container(
            decoration: const BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    localizations.translate('privacy_policy_title') ?? 'Privacy Policy',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Language Toggle Buttons
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: _currentLanguage == 'en' ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: TextButton(
                        onPressed: () => _changeLanguage('en'),
                        child: Text(
                          'EN',
                          style: TextStyle(
                            color: _currentLanguage == 'en' ? AppTheme.primaryColor : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      decoration: BoxDecoration(
                        color: _currentLanguage == 'ar' ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: TextButton(
                        onPressed: () => _changeLanguage('ar'),
                        child: Text(
                          'AR',
                          style: TextStyle(
                            color: _currentLanguage == 'ar' ? AppTheme.primaryColor : Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Text(
                localizations.translate('privacy_policy_content') ?? '',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  height: 1.6,
                ),
                textDirection: _currentLanguage == 'ar' ? TextDirection.rtl : TextDirection.ltr,
              ),
            ),
          ),
          // Actions
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (widget.onDecline != null) ...[
                  OutlinedButton(
                    onPressed: widget.onDecline,
                    child: Text(
                      localizations.translate('decline') ?? 'Decline',
                      style: const TextStyle(color: AppTheme.errorColor),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                ElevatedButton(
                  onPressed: widget.onAccept,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(localizations.translate('accept') ?? 'Accept'),
                ),
              ],
            ),
          ),
        ],
      ),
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
