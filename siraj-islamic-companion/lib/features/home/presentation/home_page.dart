import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SIRAJ', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2)),
        actions: [
          IconButton(
            tooltip: 'Settings (coming soon)',
            onPressed: () => _showComingSoon(context),
            icon: const Icon(Icons.tune_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 760;
            final horizontal = constraints.maxWidth >= 1100 ? 48.0 : 20.0;
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontal, 12, horizontal, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _WelcomeCard(),
                      const SizedBox(height: 20),
                      Text('Your daily worship', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      GridView.count(
                        crossAxisCount: wide ? 3 : (constraints.maxWidth >= 520 ? 2 : 1),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: wide ? 2.35 : (constraints.maxWidth >= 520 ? 2.1 : 3.1),
                        children: const [
                          _FeatureTile(icon: Icons.access_alarm_rounded, title: 'Prayer & Ramadan times', subtitle: 'Timetable and reminders'),
                          _FeatureTile(icon: Icons.volume_up_rounded, title: 'Siren & Adhan', subtitle: 'Personal audio schedules'),
                          _FeatureTile(icon: Icons.menu_book_rounded, title: 'Learn Salah', subtitle: 'Guided learning modes'),
                          _FeatureTile(icon: Icons.nightlight_round, title: 'Tahajjud', subtitle: 'Night prayer reminders'),
                          _FeatureTile(icon: Icons.calendar_month_rounded, title: 'Islamic occasions', subtitle: 'Prepare ahead of time'),
                          _FeatureTile(icon: Icons.explore_rounded, title: 'Qibla & Quran', subtitle: 'Future module'),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Text('Starter preview', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text('This is the foundation only. Prayer-time data, audio scheduling and verified learning content will be added in the next milestones.'),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings module is planned for the next milestone.')));
  }
}

class _WelcomeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(colors: [scheme.primary, scheme.tertiary]),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.nightlight_round, color: Colors.white, size: 30),
          const SizedBox(height: 18),
          Text('A little light for every day.', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Prayer • Learning • Ramadan • Reminders', style: TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 14),
            Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
            ])),
          ],
        ),
      ),
    );
  }
}
