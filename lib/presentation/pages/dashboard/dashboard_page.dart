import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/theme/theme_bloc.dart';
import '../../common/widgets/enhanced_course_card.dart';
import '../../common/widgets/review_dialog.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [const CoursesTab(), const ProfileTab()];

  @override
  Widget build(final BuildContext context) => Scaffold(
    body: _pages[_selectedIndex],
    bottomNavigationBar: BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex,
      onTap: (final index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      selectedLabelStyle: AppTextStyles.navLabelActive,
      unselectedLabelStyle: AppTextStyles.navLabel,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.school_outlined),
          activeIcon: Icon(Icons.school),
          label: 'Courses',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    ),
  );
}

class CoursesTab extends StatefulWidget {
  const CoursesTab({super.key});

  @override
  State<CoursesTab> createState() => _CoursesTabState();
}

class _CoursesTabState extends State<CoursesTab> {
  @override
  Widget build(final BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Courses')),
    body: _buildCoursesList(),
  );

  Widget _buildCoursesList() {
    final courses = _getSampleCourses();

    return ListView.builder(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: courses.length,
      itemBuilder: (final context, final index) {
        final course = courses[index];
        return EnhancedCourseCard(
          title: course['title'] as String,
          instructor: course['instructor'] as String,
          rating: course['rating'] as double,
          studentsCount: course['studentsCount'] as int,
          price: course['price'] as String,
          imageUrl: course['imageUrl'] as String,
          onTap: () {
            // Disabled - no action on card tap
          },
          onReview: () {
            _showReviewDialog(context, course['title'] as String);
          },
          onBookmark: () {
            // TODO: Implement bookmark functionality
          },
        );
      },
    );
  }

  List<Map<String, dynamic>> _getSampleCourses() => [
    {
      'title': 'Flutter Development Bootcamp',
      'instructor': 'John Smith',
      'rating': 4.8,
      'studentsCount': 1250,
      'price': '₹999',
      'imageUrl':
          'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=400',
    },
    {
      'title': 'React Native Masterclass',
      'instructor': 'Sarah Johnson',
      'rating': 4.6,
      'studentsCount': 890,
      'price': '₹1,499',
      'imageUrl':
          'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=400',
    },
    {
      'title': 'UI/UX Design Fundamentals',
      'instructor': 'Mike Chen',
      'rating': 4.9,
      'studentsCount': 2100,
      'price': '₹799',
      'imageUrl':
          'https://images.unsplash.com/photo-1558655146-d09347e92766?w=400',
    },
    {
      'title': 'Python for Data Science',
      'instructor': 'Dr. Emily Davis',
      'rating': 4.7,
      'studentsCount': 1650,
      'price': '₹1,999',
      'imageUrl':
          'https://images.unsplash.com/photo-1526379095098-d400fd0bf935?w=400',
    },
    {
      'title': 'JavaScript Advanced Concepts',
      'instructor': 'Alex Rodriguez',
      'rating': 4.5,
      'studentsCount': 980,
      'price': '₹1,299',
      'imageUrl':
          'https://images.unsplash.com/photo-1579468118864-1b9ea3c0db4a?w=400',
    },
  ];

  void _showReviewDialog(final BuildContext context, final String courseTitle) {
    showDialog(
      context: context,
      builder: (final context) => ReviewDialog(
        courseTitle: courseTitle,
        onSubmit: (final rating, final comment) {
          // TODO: Submit review to backend
          print('Review submitted: $rating stars, comment: $comment');
        },
      ),
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(final BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Profile'),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            // TODO: Open settings
          },
        ),
      ],
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildProfileHeader(),
          const SizedBox(height: 24),
          _buildProfileOptions(context),
        ],
      ),
    ),
  );

  Widget _buildProfileHeader() => Card(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: Text(
              'JD',
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'john.doe@example.com',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildProfileOptions(final BuildContext context) {
    final options = [
      {'title': 'Edit Profile', 'icon': Icons.edit, 'onTap': () {}},
      {'title': 'Notifications', 'icon': Icons.notifications, 'onTap': () {}},
      {
        'title': 'Theme',
        'icon': Icons.dark_mode,
        'onTap': () => _showThemeDialog(context),
      },
      {'title': 'Privacy', 'icon': Icons.privacy_tip, 'onTap': () {}},
      {'title': 'Help & Support', 'icon': Icons.help, 'onTap': () {}},
      {'title': 'About', 'icon': Icons.info, 'onTap': () {}},
      {
        'title': 'Logout',
        'icon': Icons.logout,
        'onTap': () => _showLogoutDialog(context),
      },
    ];

    return Column(
      children: options
          .map(
            (final option) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(
                  option['icon'] as IconData,
                  color: AppColors.primary,
                ),
                title: Text(
                  option['title'] as String,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                onTap: option['onTap'] as VoidCallback,
              ),
            ),
          )
          .toList(),
    );
  }

  void _showThemeDialog(final BuildContext context) {
    final currentThemeMode = context.read<ThemeBloc>().state.themeMode;

    showDialog(
      context: context,
      builder: (final context) => AlertDialog(
        title: const Text('Choose Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildThemeOption(
              context,
              'System',
              ThemeMode.system,
              Icons.brightness_auto,
              currentThemeMode,
            ),
            _buildThemeOption(
              context,
              'Light',
              ThemeMode.light,
              Icons.light_mode,
              currentThemeMode,
            ),
            _buildThemeOption(
              context,
              'Dark',
              ThemeMode.dark,
              Icons.dark_mode,
              currentThemeMode,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption(
    final BuildContext context,
    final String title,
    final ThemeMode themeMode,
    final IconData icon,
    final ThemeMode currentMode,
  ) {
    final isSelected = currentMode == themeMode;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(
          color: isSelected ? AppColors.primary : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check, color: AppColors.primary)
          : null,
      onTap: () {
        context.read<ThemeBloc>().add(ThemeChanged(themeMode: themeMode));
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Theme changed to $title'),
            backgroundColor: AppColors.primary,
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }

  void _showLogoutDialog(final BuildContext context) {
    showDialog(
      context: context,
      builder: (final context) => AlertDialog(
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
              context.read<AuthBloc>().add(const AuthLogoutRequested());
              context.go('/login');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
