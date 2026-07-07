import 'package:flutter/material.dart';

import '../../../shared/widgets/fade_in.dart';
import '../../../shared/widgets/flowbit_card.dart';
import '../../../shared/widgets/status_badge.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FadeIn(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(
            MediaQuery.sizeOf(context).width < 700 ? 16 : 28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('設定', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                '今は学習用のダミーデータで動作しています。将来の外部連携はここから増やします。',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              FlowbitCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('データソース', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 12),
                    const StatusBadge(
                      label: 'Dummy Repository',
                      color: Color(0xFF2563EB),
                      icon: Icons.storage_outlined,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Supabaseへ移行するときは projectRepositoryProvider の返却先を差し替えます。',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FlowbitCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('将来追加する設定', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 12),
                    const _SettingItem(
                      icon: Icons.cloud_outlined,
                      label: 'Supabase接続',
                    ),
                    const _SettingItem(
                      icon: Icons.notifications_outlined,
                      label: '期限通知',
                    ),
                    const _SettingItem(
                      icon: Icons.photo_library_outlined,
                      label: '工程写真アップロード',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingItem extends StatelessWidget {
  const _SettingItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF64748B)),
          const SizedBox(width: 10),
          Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
