import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../navigation/app_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../features/auth/presentation/providers/auth_state_provider.dart';
import '../../features/auth/domain/entities/user.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final currentRoute = ModalRoute.of(context)?.settings.name;

    return Drawer(
      backgroundColor: AppColors.surface(context),
      child: Column(
        children: [
          _buildHeader(context, user?.displayName ?? 'Admin', user?.initials ?? 'A'),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _DrawerItem(
                  icon: Icons.dashboard_outlined,
                  activeIcon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  route: AppRouter.dashboard,
                  isActive: currentRoute == AppRouter.dashboard,
                ),
                _DrawerItem(
                  icon: Icons.people_outline_rounded,
                  activeIcon: Icons.people_rounded,
                  label: 'Students',
                  route: '/students', // Future routes
                  isActive: currentRoute == '/students',
                ),
                _DrawerItem(
                  icon: Icons.book_outlined,
                  activeIcon: Icons.book_rounded,
                  label: 'Courses',
                  route: '/courses',
                  isActive: currentRoute == '/courses',
                ),
                _DrawerItem(
                  icon: Icons.mark_email_unread_outlined,
                  activeIcon: Icons.mark_email_unread_rounded,
                  label: 'Enquiries',
                  route: '/enquiries',
                  isActive: currentRoute == '/enquiries',
                ),
                _DrawerItem(
                  icon: Icons.payments_outlined,
                  activeIcon: Icons.payments_rounded,
                  label: 'Transactions',
                  route: '/transactions',
                  isActive: currentRoute == '/transactions',
                ),
                _DrawerItem(
                  icon: Icons.card_membership_outlined,
                  activeIcon: Icons.card_membership_rounded,
                  label: 'Certificates',
                  route: '/certificates',
                  isActive: currentRoute == '/certificates',
                ),
                
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Divider(),
                ),
                
                _DrawerItem(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  route: '/settings',
                  isActive: currentRoute == '/settings',
                ),
              ],
            ),
          ),
          
          _buildFooter(context, ref),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String name, String initials) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 24,
        left: 24,
        right: 24,
        bottom: 24,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.border(context)),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary,
            child: Text(
              initials,
              style: AppTextStyles.subheading.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.subheading.copyWith(
                    color: AppColors.textPrimary(context),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Super Admin',
                  style: AppTextStyles.metadata.copyWith(
                    color: AppColors.textLabel(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.border(context)),
        ),
      ),
      child: ListTile(
        onTap: () => _handleLogout(context, ref),
        leading: Icon(Icons.logout_rounded, color: const Color(0xFFDC2626)),
        title: Text(
          'Logout',
          style: AppTextStyles.label.copyWith(
            color: const Color(0xFFDC2626),
            fontWeight: FontWeight.w600,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _handleLogout(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(authStateNotifierProvider.notifier).logout();
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final String route;
  final bool isActive;

  const _DrawerItem({
    required this.icon,
    this.activeIcon,
    required this.label,
    required this.route,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primary : AppColors.textLabel(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        onTap: isActive 
          ? () => Navigator.pop(context)
          : () => Navigator.pushReplacementNamed(context, route),
        leading: Icon(
          isActive ? (activeIcon ?? icon) : icon,
          color: color,
          size: 22,
        ),
        title: Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: color,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        selected: isActive,
        selectedTileColor: AppColors.primary.withOpacity(0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
