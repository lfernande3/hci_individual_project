import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/onboarding_provider.dart';
import '../../core/theme/colors.dart';

/// Onboarding page with 5-step tour
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<OnboardingProvider>(
        builder: (context, onboardingProvider, child) {
          return PageView.builder(
            itemCount: onboardingProvider.totalSteps,
            onPageChanged: (index) {
              onboardingProvider.goToStep(index);
            },
            itemBuilder: (context, index) {
              return _OnboardingStep(stepIndex: index);
            },
          );
        },
      ),
    );
  }
}

class _OnboardingStep extends StatelessWidget {
  final int stepIndex;

  const _OnboardingStep({required this.stepIndex});

  @override
  Widget build(BuildContext context) {
    final onboardingProvider = Provider.of<OnboardingProvider>(context);
    
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: onboardingProvider.progress,
              backgroundColor: AppColors.grey300,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
            
            const SizedBox(height: 32),
            
            // Step content
            Expanded(
              child: _buildStepContent(context, stepIndex),
            ),
            
            // Navigation buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Skip/Back button
                TextButton(
                  onPressed: onboardingProvider.isFirstStep
                      ? () => onboardingProvider.skipOnboarding()
                      : () => onboardingProvider.previousStep(),
                  child: Text(
                    onboardingProvider.isFirstStep ? 'Skip' : 'Back',
                    style: TextStyle(color: AppColors.grey500),
                  ),
                ),
                
                // Next/Done button
                ElevatedButton(
                  onPressed: onboardingProvider.isLastStep
                      ? () => onboardingProvider.completeOnboarding()
                      : () => onboardingProvider.nextStep(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    onboardingProvider.isLastStep ? 'Get Started' : 'Next',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent(BuildContext context, int step) {
    final theme = Theme.of(context);
    final onboardingProvider = Provider.of<OnboardingProvider>(context);
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Step icon
        _getStepIcon(step),
        
        const SizedBox(height: 32),
        
        // Step title
        Text(
          onboardingProvider.getStepTitle(step),
          style: theme.textTheme.headlineMedium?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        
        const SizedBox(height: 16),
        
        // Step description
        Text(
          onboardingProvider.getStepDescription(step),
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.7),
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        
        const SizedBox(height: 32),
        
        // Step-specific content
        _getStepSpecificContent(context, step),
      ],
    );
  }

  Widget _getStepIcon(int step) {
    const iconSize = 80.0;
    
    switch (step) {
      case 0:
        return const Icon(
          Icons.school,
          size: iconSize,
          color: AppColors.primary,
        );
      case 1:
        return const Icon(
          Icons.account_circle,
          size: iconSize,
          color: AppColors.secondaryOrange,
        );
      case 2:
        return const Icon(
          Icons.event,
          size: iconSize,
          color: AppColors.secondaryPurple,
        );
      case 3:
        return const Icon(
          Icons.navigation,
          size: iconSize,
          color: AppColors.primary,
        );
      case 4:
        return const Icon(
          Icons.settings,
          size: iconSize,
          color: AppColors.secondaryOrange,
        );
      default:
        return const Icon(
          Icons.help,
          size: iconSize,
          color: AppColors.grey500,
        );
    }
  }

  Widget _getStepSpecificContent(BuildContext context, int step) {
    switch (step) {
      case 0:
        return _buildWelcomeContent(context);
      case 1:
        return _buildLoginStatusContent(context);
      case 2:
        return _buildNextEventContent(context);
      case 3:
        return _buildNavigationContent(context);
      case 4:
        return _buildPermissionsContent(context);
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildWelcomeContent(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.school, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  'CityUHK',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Spacer(),
                Text(
                  'Log In',
                  style: TextStyle(
                    color: AppColors.primary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text('App Preview'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginStatusContent(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.school, color: AppColors.primary),
            const SizedBox(width: 8),
            const Text('CityUHK'),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary),
              ),
              child: const Text(
                'John Doe',
                style: TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNextEventContent(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.secondaryOrange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'LECTURE',
                    style: TextStyle(
                      color: AppColors.secondaryOrange,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'W5',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Computer Networks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 4),
            const Text('CS3201'),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 6),
                const Text('Today at 2:00 PM'),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 6),
                const Text('AC1-LT9'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationContent(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.calendar_today, 'Timetable'),
            _buildNavItem(Icons.chat_bubble, 'Chatbot'),
            _buildNavItem(Icons.qr_code, 'CityU ID'),
            _buildNavItem(Icons.account_circle, 'Account'),
            _buildNavItem(Icons.settings, 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildPermissionsContent(BuildContext context) {
    return Column(
      children: [
        _buildPermissionItem(
          Icons.notifications,
          'Notifications',
          'Get alerts for upcoming classes and events',
        ),
        const SizedBox(height: 16),
        _buildPermissionItem(
          Icons.location_on,
          'Location',
          'Find nearby campus facilities and services',
        ),
      ],
    );
  }

  Widget _buildPermissionItem(IconData icon, String title, String description) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        subtitle: Text(description),
        trailing: Switch(
          value: true,
          onChanged: (value) {
            // Handle permission toggle
          },
          activeColor: AppColors.primary,
        ),
      ),
    );
  }
}
