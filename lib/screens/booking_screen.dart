import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/widgets/index.dart';
import 'package:hatimcleany/services/index.dart';

class BookingScreen extends StatefulWidget {
  final CleaningService service;

  const BookingScreen({required this.service, Key? key}) : super(key: key);

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late TextEditingController _addressController;
  late TextEditingController _phoneController;
  late TextEditingController _notesController;
  late GlobalKey<FormState> _formKey;
  
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  bool _loadingUserData = true;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController();
    _phoneController = TextEditingController();
    _notesController = TextEditingController();
    _formKey = GlobalKey<FormState>();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final supabaseService = SupabaseService();
    final user = supabaseService.getCurrentUser();
    if (user != null) {
      try {
        final profile = await supabaseService.getUserProfile(user.id);
        if (mounted) {
          setState(() {
            _addressController.text = profile['address'] ?? '';
            _phoneController.text = profile['phone_number'] ?? '';
            _loadingUserData = false;
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            _loadingUserData = false;
          });
        }
      }
    } else {
      setState(() {
        _loadingUserData = false;
      });
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _handleBooking() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedDate == null || _selectedTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select date and time')),
        );
        return;
      }

      final bookingDateTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      showDialog(
        context: context,
        builder: (_) => BookingConfirmationDialog(
          serviceName: widget.service.name,
          date:
              '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
          time:
              '${_selectedTime!.hour}:${_selectedTime!.minute.toString().padLeft(2, '0')}',
          address: _addressController.text,
          totalPrice: widget.service.price,
          onConfirm: () {
            Navigator.pop(context);
            _confirmBooking(bookingDateTime);
          },
          onCancel: () => Navigator.pop(context),
        ),
      );
    }
  }

  void _confirmBooking(DateTime bookingDateTime) {
    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthAuthenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please login to book')),
      );
      return;
    }
    final booking = Booking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: authState.userId,
      serviceId: widget.service.id,
      bookingDate: _selectedDate!,
      bookingTime: bookingDateTime,
      address: _addressController.text,
      phoneNumber: _phoneController.text,
      notes: _notesController.text,
      totalPrice: widget.service.price,
      createdAt: DateTime.now(),
    );

    context.read<BookingBloc>().add(CreateBookingEvent(booking: booking));
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('booking') ?? 'Booking'),
      ),
      body: _loadingUserData
          ? const Center(child: CircularProgressIndicator())
          : BlocListener<BookingBloc, BookingState>(
        listener: (context, state) {
          if (state is BookingCreated) {
            showDialog(
              context: context,
              builder: (_) => SuccessDialog(
                message: localizations?.translate('booking_confirmed') ??
                    'Booking Confirmed!',
                onDismiss: () {
                  Navigator.pop(context);
                  Navigator.of(context).pushReplacementNamed('/order-history');
                },
              ),
            );
          } else if (state is BookingError) {
            showDialog(
              context: context,
              builder: (_) => ErrorDialog(
                message: state.message,
                onDismiss: () => Navigator.pop(context),
              ),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Service Info Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations?.translate('service_details') ?? 'Service Details',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.accentColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.service.name,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.service.description,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  localizations?.translate('price') ?? 'Price',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${widget.service.price.toStringAsFixed(2)} JOD',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppTheme.accentColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  localizations?.translate('duration') ?? 'Duration',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${widget.service.durationMinutes} ${localizations?.translate('minutes') ?? 'minutes'}',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Booking Details Section
                Text(
                  localizations?.translate('booking') ?? 'Booking Details',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                // Date Selection
                Text(
                  localizations?.translate('select_date') ?? 'Select Date',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ListTile(
                  title: Text(
                    _selectedDate != null
                        ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                        : (localizations?.translate('select_date') ?? 'Select date'),
                  ),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 90)),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        _selectedDate = pickedDate;
                      });
                    }
                  },
                ),
                if (_selectedDate != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '${localizations?.translate('selected') ?? 'Selected'}: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.accentColor,
                      ),
                    ),
                  ),
                const SizedBox(height: 24),

                // Time Selection
                Text(
                  localizations?.translate('select_time') ?? 'Select Time',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ListTile(
                  title: Text(
                    _selectedTime?.format(context) ?? (localizations?.translate('select_time') ?? 'Select time'),
                  ),
                  trailing: const Icon(Icons.access_time),
                  onTap: () async {
                    final timeOfDay = await showTimePicker(
                      context: context,
                      initialTime: _selectedTime ?? TimeOfDay.now(),
                    );
                    if (timeOfDay != null) {
                      setState(() {
                        _selectedTime = timeOfDay;
                      });
                    }
                  },
                ),
                const SizedBox(height: 24),

                // Address and Phone Section
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations?.translate('contact_information') ?? 'Contact Information',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: localizations?.translate('address') ?? 'Address',
                          hint: 'Enter your full address',
                          controller: _addressController,
                          prefixIcon: const Icon(Icons.location_on),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return localizations?.translate('required_field');
                            }
                            return null;
                          },
                          maxLines: 2,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: localizations?.translate('phone') ?? 'Phone',
                          hint: 'Enter your phone number',
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          prefixIcon: const Icon(Icons.phone),
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return localizations?.translate('required_field');
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Notes Section
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations?.translate('additional_notes') ?? 'Additional Notes',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        CustomTextField(
                          label: localizations?.translate('notes_optional') ?? 'Notes (Optional)',
                          hint: localizations?.translate('special_requests') ?? 'Any special requests?',
                          controller: _notesController,
                          prefixIcon: const Icon(Icons.note),
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Book Button
                BlocBuilder<BookingBloc, BookingState>(
                  builder: (context, state) {
                    return CustomButton(
                      label: localizations?.translate('book_now') ??
                          'Book Now',
                      onPressed: _handleBooking,
                      isLoading: state is BookingLoading,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
