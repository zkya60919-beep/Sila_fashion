import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/locale_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../main.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final auth = ref.watch(authNotifierProvider);
    final locale = ref.watch(localeProvider);
    final theme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.secondary,
                backgroundImage: auth.user?.profileImage.isNotEmpty == true ? NetworkImage(auth.user!.profileImage) : null,
                child: auth.user?.profileImage.isNotEmpty != true
                    ? Text(
                        auth.user?.fullName.substring(0, 1).toUpperCase() ?? 'U',
                        style: const TextStyle(fontSize: 36, color: Colors.white),
                      )
                    : null,
              ),
              const SizedBox(height: 16),
              Text(auth.user?.fullName ?? 'User', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(auth.user?.email ?? '', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
            ]),
          ),
          const SizedBox(height: 32),

          // Settings
          _sectionTitle(context, 'Settings'),
          _switchTile(context, Icons.language, 'Arabic Language', locale.isArabic, (v) {
            ref.read(localeProvider.notifier).setLocale(v ? const Locale('ar') : const Locale('en'));
          }),
          _switchTile(context, Icons.dark_mode, 'Dark Mode', theme.isDark, (v) {
            ref.read(themeProvider.notifier).setThemeMode(v ? ThemeMode.dark : ThemeMode.light);
          }),

          const SizedBox(height: 16),
          _sectionTitle(context, 'Shopping'),
          _tile(context, Icons.receipt_long, 'My Orders', () => context.push('/orders')),
          _tile(context, Icons.favorite, 'Wishlist', () => context.push('/wishlist')),
          _tile(context, Icons.location_on_outlined, 'Addresses', () {}),

          const SizedBox(height: 16),
          _sectionTitle(context, 'Account'),
          _tile(context, Icons.edit, 'Edit Profile', () => context.push('/edit-profile')),
          _tile(context, Icons.notifications_outlined, 'Notifications', () => context.push('/notifications')),

          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {
                ref.read(authNotifierProvider.notifier).logout();
              },
              icon: const Icon(Icons.logout, color: AppColors.error),
              label: const Text('Logout', style: TextStyle(color: AppColors.error)),
              style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.error)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textSecondary, fontWeight: FontWeight.w600)));
  }

  Widget _tile(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: onTap,
      ),
    );
  }

  Widget _switchTile(BuildContext context, IconData icon, String title, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? AppColors.surfaceDark : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: SwitchListTile(
        secondary: Icon(icon, color: AppColors.primary),
        title: Text(title),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
