import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/utils/date_utils.dart';
import '../../domain/entities/event.dart';

/// Next event widget for homepage
class NextEventWidget extends StatelessWidget {
  final Event? nextEvent;
  final int? weekNumber;
  final VoidCallback? onTap;

  const NextEventWidget({
    super.key,
    this.nextEvent,
    this.weekNumber,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.4, // Half screen height
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark 
              ? AppColors.darkSurface.withOpacity(0.8)
              : AppColors.lightSurface.withOpacity(0.8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            // Week number in top right
            if (weekNumber != null)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'W$weekNumber',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            
            // Main content
            Padding(
              padding: const EdgeInsets.all(24),
              child: nextEvent != null 
                  ? _buildEventContent(context, nextEvent!)
                  : _buildPlaceholderContent(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventContent(BuildContext context, Event event) {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Event type badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.secondaryOrange.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            event.type.name.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: AppColors.secondaryOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Event title
        Text(
          event.title,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        
        const SizedBox(height: 8),
        
        // Course code if available
        if (event.courseCode != null)
          Text(
            event.courseCode!,
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
        
        const Spacer(),
        
        // Time and location info
        Row(
          children: [
            Icon(
              Icons.schedule,
              size: 20,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${AppDateUtils.getRelativeDateString(event.startTime)} at ${AppDateUtils.formatTime(event.startTime)}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 8),
        
        Row(
          children: [
            Icon(
              Icons.location_on,
              size: 20,
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                event.room != null 
                    ? '${event.location}, ${event.room}'
                    : event.location,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 16),
        
        // Tap hint
        Text(
          'Tap to view timetable',
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.primary.withOpacity(0.7),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceholderContent(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.event_available,
          size: 48,
          color: theme.colorScheme.onSurface.withOpacity(0.3),
        ),
        
        const SizedBox(height: 24),
        
        Text(
          'Welcome back to CityUHK Mobile',
          style: theme.textTheme.headlineMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        
        const SizedBox(height: 16),
        
        Text(
          'No upcoming events found.\nYour next class or event will appear here.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
            height: 1.5,
          ),
        ),
        
        const Spacer(),
        
        Text(
          'Tap to view full timetable',
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.primary.withOpacity(0.7),
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}
