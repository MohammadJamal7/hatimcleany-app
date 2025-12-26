import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hatimcleany/bloc/index.dart';
import 'package:hatimcleany/config/theme.dart';
import 'package:hatimcleany/config/constants.dart';
import 'package:hatimcleany/l10n/app_localizations.dart';
import 'package:hatimcleany/widgets/index.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = null;
    context.read<ServiceBloc>().add(const FetchServicesEvent());
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    // Updated Arabic categories from Supabase
    final categories = [
      Localizations.localeOf(context).languageCode == 'ar' ? 'الكل' : 'All',
      'تنظيف ما بعد البناء',
      'تنظيف النوافذ',
      'تنظيف المكاتب',
      'تنظيف البيوت',
      'تنظيف السجاد والموكيت',
      'تنظيف خزانات المياه',
      'تنظيف الأرضي',
      'تقييم',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations?.translate('home') ?? 'Home'),
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter bar
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isAll = cat == 'All' || cat == 'الكل';
                final isSelected = (_selectedCategory == null && isAll) || (_selectedCategory == cat);
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (isAll) {
                        _selectedCategory = null;
                        context.read<ServiceBloc>().add(const FetchServicesEvent());
                      } else {
                        _selectedCategory = cat;
                        context.read<ServiceBloc>().add(FetchServicesByCategoryEvent(category: cat));
                      }
                    });
                  },
                  selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.15),
                  backgroundColor: Colors.grey[200],
                  labelStyle: TextStyle(
                    color: isSelected ? Theme.of(context).colorScheme.primary : Colors.black87,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ServiceBloc, ServiceState>(
              builder: (context, state) {
                if (state is ServiceLoading) {
                  return const LoadingWidget();
                } else if (state is ServiceError) {
                  return EmptyStateWidget(
                    message: state.message,
                    onRetry: () {
                      if (_selectedCategory == null) {
                        context.read<ServiceBloc>().add(const FetchServicesEvent());
                      } else {
                        context.read<ServiceBloc>().add(FetchServicesByCategoryEvent(category: _selectedCategory!));
                      }
                    },
                  );
                } else if (state is ServiceLoaded) {
                  if (state.services.isEmpty) {
                    return EmptyStateWidget(
                      message: localizations?.translate('all_services') ?? 'No services available',
                    );
                  }

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizations?.translate('featured') ?? 'Featured Services',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: state.services.length,
                          itemBuilder: (context, index) {
                            final service = state.services[index];
                            return ServiceCard(
                              service: service,
                              onTap: () {
                                Navigator.of(context).pushNamed(
                                  '/service-details',
                                  arguments: service,
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  );
                }

                return EmptyStateWidget(
                  message: localizations?.translate('all_services') ?? 'No services available',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
