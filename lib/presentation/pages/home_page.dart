import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../widgets/next_event_widget.dart';
import '../widgets/grid_item_widget.dart';
import '../widgets/loading_widget.dart';
import '../../core/theme/colors.dart';

/// Homepage with next event widget and grid
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/images/cityu_logo.png', // Placeholder
              height: 32,
              width: 32,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.school,
                color: AppColors.primary,
                size: 32,
              ),
            ),
            const SizedBox(width: 8),
            const Text('CityUHK'),
          ],
        ),
        actions: [
          Consumer<UserProvider>(
            builder: (context, userProvider, child) {
              if (userProvider.isLoading) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: SmallLoadingWidget(),
                );
              }
              
              return TextButton(
                onPressed: () {
                  // Navigate to login or show user profile
                },
                child: Text(
                  userProvider.displayName,
                  style: TextStyle(
                    color: userProvider.needsLogin 
                        ? AppColors.primary.withOpacity(0.7)
                        : AppColors.primary,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            // Next Event Widget
            NextEventWidget(
              // TODO: Connect with actual data
              nextEvent: null,
              weekNumber: 5,
            ),
            
            // Grid Section
            Padding(
              padding: EdgeInsets.all(16),
              child: _GridSection(),
            ),
            
            // Feeds Section
            Padding(
              padding: EdgeInsets.all(16),
              child: _FeedsSection(),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridSection extends StatelessWidget {
  const _GridSection();

  @override
  Widget build(BuildContext context) {
    final gridItems = [
      {'title': 'Student Life', 'icon': Icons.groups},
      {'title': 'Campus', 'icon': Icons.location_city},
      {'title': 'Grade Report', 'icon': Icons.assessment},
      {'title': 'Important Contacts', 'icon': Icons.contacts},
      {'title': 'Room Availability', 'icon': Icons.meeting_room},
      {'title': 'Academic Calendar', 'icon': Icons.event},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Access',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: gridItems.length,
          itemBuilder: (context, index) {
            final item = gridItems[index];
            return GridItemWidget(
              title: item['title'] as String,
              icon: item['icon'] as IconData,
              onTap: () {
                // Navigate to respective page
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item['title']} tapped')),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class _FeedsSection extends StatelessWidget {
  const _FeedsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Latest Updates',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        // News Section
        _buildFeedSection(
          context,
          'News',
          Icons.newspaper,
          [
            'CityUHK Ranks Among Top Universities',
            'New Research Center Opens',
            'Student Exchange Programs Available',
          ],
        ),
        
        const SizedBox(height: 24),
        
        // CAP Section
        _buildFeedSection(
          context,
          'CAP Activities',
          Icons.school,
          [
            'Photography Workshop - 3 days left',
            'Community Service Project',
            'Leadership Training Session',
          ],
        ),
        
        const SizedBox(height: 24),
        
        // CityUTube Section
        _buildFeedSection(
          context,
          'CityUTube',
          Icons.play_circle,
          [
            'Campus Tour 2024',
            'Research Spotlight: AI Innovation',
            'Student Success Stories',
          ],
        ),
      ],
    );
  }

  Widget _buildFeedSection(
    BuildContext context,
    String title,
    IconData icon,
    List<String> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Card(
            child: ListTile(
              title: Text(
                item,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$item tapped')),
                );
              },
            ),
          ),
        )),
      ],
    );
  }
}
