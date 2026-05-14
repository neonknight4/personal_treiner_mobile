import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'admin/dashboard_screen.dart';
import 'admin/users_screen.dart';
import 'admin/audit_log_screen.dart';
import 'admin/settings_screen.dart';
import 'user/home_screen.dart';
import 'shared/profile_screen.dart';

class ShellScreen extends StatefulWidget {
  final String role;
  final VoidCallback onLogout;

  const ShellScreen({super.key, required this.role, required this.onLogout});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  bool get _isAdmin => widget.role == 'admin' || widget.role == 'superadmin';

  // Trainer tabs: Početna · Klijenti · Kalendar · Analitika · Profil
  // Client tabs:  Danas · Kalendar · Progres · Vežbe · Profil
  // Superadmin:   same as trainer for now
  List<_Tab> get _tabs {
    if (_isAdmin) {
      return [
        const _Tab(Icons.grid_view_outlined, Icons.grid_view, 'Početna'),
        const _Tab(Icons.people_outline, Icons.people, 'Klijenti'),
        const _Tab(Icons.calendar_today_outlined, Icons.calendar_today, 'Raspored'),
        const _Tab(Icons.bar_chart_outlined, Icons.bar_chart, 'Analitika'),
        const _Tab(Icons.person_outline, Icons.person, 'Profil'),
      ];
    }
    return [
      const _Tab(Icons.home_outlined, Icons.home, 'Danas'),
      const _Tab(Icons.calendar_today_outlined, Icons.calendar_today, 'Kalendar'),
      const _Tab(Icons.show_chart_outlined, Icons.show_chart, 'Progres'),
      const _Tab(Icons.fitness_center_outlined, Icons.fitness_center, 'Vežbe'),
      const _Tab(Icons.person_outline, Icons.person, 'Profil'),
    ];
  }

  Widget _buildPage(int index) {
    if (_isAdmin) {
      switch (index) {
        case 0: return DashboardScreen();
        case 1: return UsersScreen();
        case 2: return AuditLogScreen(); // placeholder until CalendarScreen
        case 3: return const SettingsScreen(); // placeholder until AnalyticsScreen
        case 4: return ProfileScreen(onLogout: widget.onLogout);
      }
    } else {
      switch (index) {
        case 0: return HomeScreen();
        case 1: return HomeScreen(); // placeholder until ClientCalendarScreen
        case 2: return HomeScreen(); // placeholder until ProgressScreen
        case 3: return HomeScreen(); // placeholder until ExerciseLibraryScreen
        case 4: return ProfileScreen(onLogout: widget.onLogout);
      }
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = _tabs;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: IndexedStack(
        index: _index,
        children: List.generate(tabs.length, _buildPage),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.bg1,
          border: Border(top: BorderSide(color: AppColors.borderSubtle)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: List.generate(tabs.length, (i) {
                final active = i == _index;
                final tab = tabs[i];
                return Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _index = i),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          active ? tab.activeIcon : tab.icon,
                          size: 22,
                          color: active ? AppColors.textPrimary : AppColors.textTertiary,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          tab.label,
                          style: TextStyle(
                            fontSize: 10,
                            color: active ? AppColors.textPrimary : AppColors.textTertiary,
                            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                            letterSpacing: 0.01,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tab {
  final IconData icon, activeIcon;
  final String label;
  const _Tab(this.icon, this.activeIcon, this.label);
}
