import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/main.dart';
import 'package:hatimcleany/services/index.dart';
import 'package:hatimcleany/widgets/index.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;

  bool _loadingProfile = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();

    // Load user profile data
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    final supabaseService = SupabaseService();
    final user = supabaseService.getCurrentUser();
    if (user != null) {
      _emailController.text = user.email ?? '';
      try {
        final profile = await supabaseService.getUserProfile(user.id);
        _nameController.text = profile['name'] ?? '';
        _phoneController.text = profile['phone_number'] ?? '';
        _addressController.text = profile['address'] ?? '';
      } catch (e) {
        // If profile not found, leave fields blank
      }
    }
    if (mounted) {
      setState(() {
        _loadingProfile = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthBloc>().add(const AuthSignOutEvent());
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _changeLanguage(String language) {
    myAppKey.currentState?.changeLanguage(language);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('profile') ?? 'Profile'),
      ),
      body: _loadingProfile
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Profile Header
            const Center(
              child: CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 50),
              ),
            ),
            const SizedBox(height: 32),

            // Profile Form
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations?.translate('edit_profile') ??
                          'Edit Profile',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: localizations?.translate('name') ?? 'Name',
                      hint: 'Enter your name',
                      controller: _nameController,
                      prefixIcon: const Icon(Icons.person),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: localizations?.translate('email') ?? 'Email',
                      hint: 'Enter your email',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: const Icon(Icons.email),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: localizations?.translate('phone') ?? 'Phone',
                      hint: 'Enter your phone',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      prefixIcon: const Icon(Icons.phone),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: localizations?.translate('address') ?? 'Address',
                      hint: 'Enter your address',
                      controller: _addressController,
                      prefixIcon: const Icon(Icons.location_on),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      label: localizations?.translate('save') ?? 'Save Changes',
                      onPressed: () async {
                        final supabaseService = SupabaseService();
                        final user = supabaseService.getCurrentUser();
                        if (user != null) {
                          await supabaseService.updateUserProfile(user.id, {
                            'name': _nameController.text.trim(),
                            'phone_number': _phoneController.text.trim(),
                            'address': _addressController.text.trim(),
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Profile updated successfully'),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Settings
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations?.translate('settings') ?? 'Settings',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    ListTile(
                      title: Text(
                        localizations?.translate('language') ?? 'Language',
                      ),
                      trailing: DropdownButton<String>(
                        value: 'en',
                        items: [
                          DropdownMenuItem(
                            value: 'en',
                            child: const Text('English'),
                          ),
                          DropdownMenuItem(
                            value: 'ar',
                            child: const Text('العربية'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            _changeLanguage(value);
                          }
                        },
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      title: Text(
                        localizations?.translate('privacy_policy') ??
                            'Privacy Policy',
                      ),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => PrivacyPolicyDialog(
                            onAccept: () => Navigator.pop(context),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            CustomButton(
              label: localizations?.translate('logout') ?? 'Logout',
              onPressed: _handleLogout,
              isOutlined: true,
            ),
          ],
        ),
      ),
    );
  }
}
