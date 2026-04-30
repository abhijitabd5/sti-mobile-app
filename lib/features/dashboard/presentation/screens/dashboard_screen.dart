import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../auth/domain/entities/user.dart';
import '../../../auth/presentation/providers/auth_state_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(currentUserProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'profile':
                  _showProfile(context, user?.name ?? 'Admin');
                  break;
                case 'logout':
                  _handleLogout(context, ref);
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Profile'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: theme.colorScheme.primary,
                child: Text(
                  user?.initials ?? 'A',
                  style: TextStyle(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            _buildWelcomeSection(theme, user?.displayName ?? 'Admin'),
            
            const SizedBox(height: 24),
            
            // Stats Cards
            _buildStatsSection(theme),
            
            const SizedBox(height: 24),
            
            // Quick Actions
            _buildQuickActionsSection(theme),
            
            const SizedBox(height: 24),
            
            // Recent Activities
            _buildRecentActivitiesSection(theme),
          ],
        ),
      ),
    );
  }
  
  Widget _buildWelcomeSection(ThemeData theme, String userName) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back, $userName!',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Here\'s what\'s happening at ${AppConstants.appName} today.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.dashboard,
              size: 48,
              color: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatsSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.5,
          children: [
            _buildStatCard(
              theme,
              'Total Students',
              '156',
              Icons.people,
              theme.colorScheme.primary,
            ),
            _buildStatCard(
              theme,
              'Active Courses',
              '12',
              Icons.book,
              Colors.green,
            ),
            _buildStatCard(
              theme,
              'Pending Enquiries',
              '8',
              Icons.help_outline,
              Colors.orange,
            ),
            _buildStatCard(
              theme,
              'Certificates Issued',
              '89',
              Icons.card_membership,
              Colors.purple,
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildStatCard(
    ThemeData theme,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  icon,
                  color: color,
                  size: 24,
                ),
                Text(
                  value,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuickActionsSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 2,
          children: [
            _buildActionCard(
              theme,
              'Add Student',
              Icons.person_add,
              () => _showComingSoon('Add Student'),
            ),
            _buildActionCard(
              theme,
              'Create Course',
              Icons.add_box,
              () => _showComingSoon('Create Course'),
            ),
            _buildActionCard(
              theme,
              'Record Payment',
              Icons.payment,
              () => _showComingSoon('Record Payment'),
            ),
            _buildActionCard(
              theme,
              'Issue Certificate',
              Icons.card_membership,
              () => _showComingSoon('Issue Certificate'),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildActionCard(
    ThemeData theme,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(
                icon,
                color: theme.colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: theme.colorScheme.onSurface.withOpacity(0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildRecentActivitiesSection(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activities',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                  child: Icon(
                    _getActivityIcon(index),
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                ),
                title: Text(_getActivityTitle(index)),
                subtitle: Text(_getActivitySubtitle(index)),
                trailing: Text(
                  _getActivityTime(index),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.5),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
  
  IconData _getActivityIcon(int index) {
    switch (index) {
      case 0: return Icons.person_add;
      case 1: return Icons.payment;
      case 2: return Icons.card_membership;
      case 3: return Icons.help_outline;
      case 4: return Icons.book;
      default: return Icons.info;
    }
  }
  
  String _getActivityTitle(int index) {
    switch (index) {
      case 0: return 'New student enrolled';
      case 1: return 'Payment received';
      case 2: return 'Certificate issued';
      case 3: return 'New enquiry received';
      case 4: return 'Course updated';
      default: return 'Activity';
    }
  }
  
  String _getActivitySubtitle(int index) {
    switch (index) {
      case 0: return 'John Doe enrolled in Heavy Equipment Operation';
      case 1: return 'Payment of ₹15,000 received from Jane Smith';
      case 2: return 'Certificate issued to Mike Johnson';
      case 3: return 'Enquiry about Crane Operation course';
      case 4: return 'Excavator Training course schedule updated';
      default: return 'Description';
    }
  }
  
  String _getActivityTime(int index) {
    switch (index) {
      case 0: return '2 hours ago';
      case 1: return '4 hours ago';
      case 2: return '1 day ago';
      case 3: return '1 day ago';
      case 4: return '2 days ago';
      default: return 'Now';
    }
  }
  
  void _showProfile(BuildContext context, String userName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Profile'),
        content: Text('Welcome, $userName!\n\nProfile management coming soon.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  void _handleLogout(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(authStateNotifierProvider.notifier).logout();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
  
  void _showComingSoon(String feature) {
    // This will be implemented when we add navigation
    debugPrint('$feature feature coming soon');
  }
}