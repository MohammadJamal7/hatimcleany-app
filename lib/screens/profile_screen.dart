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
    String? _selectedLanguage;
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

    // Set initial selected language from current locale
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final locale = Localizations.localeOf(context);
      setState(() {
        _selectedLanguage = locale.languageCode;
      });
    });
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
    final localizations = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(localizations?.translate('logout') ?? 'Logout'),
        content: Text(localizations?.translate('logout_confirm') ?? 'Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations?.translate('cancel') ?? 'Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthBloc>().add(const AuthSignOutEvent());
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: Text(localizations?.translate('logout') ?? 'Logout'),
          ),
        ],
      ),
    );
  }

  void _changeLanguage(String language) {
    myAppKey.currentState?.changeLanguage(language);
    setState(() {
      _selectedLanguage = language;
    });
  }

  void _handleDeleteAccountRequest() {
    final localizations = AppLocalizations.of(context);
    final supabaseService = SupabaseService();
    final passwordController = TextEditingController();
    final mainContext = context; // Save main context
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (stateContext, setState) => AlertDialog(
          title: Text(localizations?.translate('delete_account') ?? 'Delete Account'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  localizations?.translate('delete_account_confirm') ??
                      'Are you sure you want to request account deletion?',
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  'This action cannot be undone. All your data will be permanently deleted.',
                  style: TextStyle(color: Colors.grey[700], fontSize: 12),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: localizations?.translate('password') ?? 'Password',
                    hintText: 'Enter your password to confirm',
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                passwordController.dispose();
              },
              child: Text(localizations?.translate('cancel') ?? 'Cancel'),
            ),
            TextButton(
              onPressed: () async {
                if (passwordController.text.isEmpty) {
                  ScaffoldMessenger.of(mainContext).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter your password'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                  return;
                }

                // Close the password dialog first
                Navigator.pop(dialogContext);
                
                // Show loading dialog
                showDialog(
                  context: mainContext,
                  barrierDismissible: false,
                  builder: (loadingContext) => AlertDialog(
                    title: const Text('Deleting Account'),
                    content: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Please wait...'),
                      ],
                    ),
                  ),
                );

                try {
                  final user = supabaseService.getCurrentUser();
                  if (user == null) {
                    if (mounted) {
                      Navigator.pop(mainContext);
                    }
                    throw Exception('User not found');
                  }

                  // Verify password by attempting to re-authenticate
                  try {
                    await supabaseService.client.auth.signInWithPassword(
                      email: user.email ?? '',
                      password: passwordController.text,
                    );
                  } catch (e) {
                    if (mounted) {
                      Navigator.pop(mainContext); // Close loading dialog
                    }
                    passwordController.dispose();
                    if (mounted) {
                      ScaffoldMessenger.of(mainContext).showSnackBar(
                        const SnackBar(
                          content: Text('Incorrect password'),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                    return;
                  }

                  // Delete user account
                  await supabaseService.deleteUserAccount(user.id);

                  // Close loading dialog
                  if (mounted) {
                    Navigator.pop(mainContext);
                  }
                  
                  // Sign out
                  await supabaseService.signOut();

                  // Clear local storage
                  final localStorageService = LocalStorageService();
                  await localStorageService.clearAll();

                  if (mounted) {
                    // Show success message
                    ScaffoldMessenger.of(mainContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          localizations?.translate('success') ?? 'Account deleted successfully',
                        ),
                        backgroundColor: Colors.green,
                      ),
                    );

                    // Redirect to login
                    Future.delayed(const Duration(seconds: 1), () {
                      if (mounted) {
                        mainContext.read<AuthBloc>().add(const AuthCheckStatusEvent());
                        Navigator.of(mainContext).pushReplacementNamed('/login');
                      }
                    });
                  }
                } catch (e) {
                  if (mounted) {
                    Navigator.pop(mainContext); // Close loading dialog
                  }
                  passwordController.dispose();
                  if (mounted) {
                    ScaffoldMessenger.of(mainContext).showSnackBar(
                      SnackBar(
                        content: Text('Error: ${e.toString()}'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text(
                localizations?.translate('delete_account') ?? 'Delete Account',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    _selectedLanguage ??= Localizations.localeOf(context).languageCode;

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
                        value: _selectedLanguage,
                        items: const [
                          DropdownMenuItem(
                            value: 'en',
                            child: Text('English'),
                          ),
                          DropdownMenuItem(
                            value: 'ar',
                            child: Text('العربية'),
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
            const SizedBox(height: 12),

            // Delete Account Request Button
            CustomButton(
              label: localizations?.translate('request_delete_account') ??
                  'Request Account Deletion',
              onPressed: _handleDeleteAccountRequest,
              isOutlined: true,
            ),
          ],
        ),
      ),
    );
  }
}
