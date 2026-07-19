import 'package:flutter/material.dart';

import 'widgets/ai_assistant_card.dart';
import 'widgets/continue_working_card.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/dashboard_search_bar.dart';
import 'widgets/dashboard_sidebar.dart';
import 'widgets/pinned_projects_card.dart';
import 'widgets/quick_stats_card.dart';
import 'widgets/quick_tools_grid.dart';
import 'widgets/recent_activity_card.dart';
import 'widgets/responsive_dashboard_layout.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070B14),
      body: ResponsiveDashboardLayout(
        mobile: _buildMobileDashboard(context),
        tablet: _buildTabletDashboard(context),
        desktop: _buildDesktopDashboard(context),
      ),
    );
  }

  Widget _buildDesktopDashboard(BuildContext context) {
    return Row(
      children: [
        const DashboardSidebar(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DashboardHeader(),
                const SizedBox(height: 28),
                const DashboardSearchBar(),
                const SizedBox(height: 28),

                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: ContinueWorkingCard(),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      child: AIAssistantCard(),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quick Tools',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 18),
                          QuickToolsGrid(),
                        ],
                      ),
                    ),
                    SizedBox(width: 24),
                    SizedBox(
                      width: 340,
                      child: QuickStatsCard(),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: RecentActivityCard(),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      child: PinnedProjectsCard(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletDashboard(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DashboardHeader(),
            const SizedBox(height: 24),
            const DashboardSearchBar(),
            const SizedBox(height: 24),
            const ContinueWorkingCard(),
            const SizedBox(height: 24),
            const AIAssistantCard(),
            const SizedBox(height: 24),
            const QuickStatsCard(),
            const SizedBox(height: 28),
            const Text(
              'Quick Tools',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const QuickToolsGrid(),
            const SizedBox(height: 28),
            const RecentActivityCard(),
            const SizedBox(height: 24),
            const PinnedProjectsCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileDashboard(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DashboardHeader(),
            const SizedBox(height: 20),
            const DashboardSearchBar(),
            const SizedBox(height: 20),
            const ContinueWorkingCard(),
            const SizedBox(height: 20),
            const AIAssistantCard(),
            const SizedBox(height: 20),
            const QuickStatsCard(),
            const SizedBox(height: 24),
            const Text(
              'Quick Tools',
              style: TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            const QuickToolsGrid(),
            const SizedBox(height: 24),
            const RecentActivityCard(),
            const SizedBox(height: 20),
            const PinnedProjectsCard(),
          ],
        ),
      ),
    );
  }
}