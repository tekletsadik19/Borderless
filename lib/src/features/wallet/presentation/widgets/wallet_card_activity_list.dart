import 'package:borderless/src/features/activity/presentation/activity_transaction.dart';
import 'package:borderless/src/features/activity/presentation/widgets/activity_transaction_list.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:borderless/src/features/wallet/presentation/wallet_money_formatter.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class WalletCardActivityList extends StatelessWidget {
  const WalletCardActivityList({required this.activities, super.key});

  final List<WalletCardActivity> activities;

  @override
  Widget build(BuildContext context) {
    return ActivityTransactionList(
      transactions: activities.map(_toActivityTransaction).toList(),
    );
  }
}

ActivityTransaction _toActivityTransaction(WalletCardActivity activity) {
  final config = _CardActivityConfig.fromStatus(activity.status);

  return ActivityTransaction(
    title: activity.title,
    subtitle: activity.subtitle,
    dateGroup: _dateGroupFrom(activity.timeLabel),
    time: _timeFrom(activity.timeLabel, config.label),
    primaryAmount: WalletMoneyFormatter.signedAmountWithCurrency(
      activity.amount,
    ),
    type: activity.amount.amountMinor >= 0
        ? ActivityType.income
        : ActivityType.outgoing,
    status: config.status,
    reference: activity.reference,
    icon: config.icon,
    iconColor: config.color,
    iconBackgroundColor: config.color.withValues(alpha: 0.10),
    fee: config.label,
  );
}

String _dateGroupFrom(String label) {
  if (label.startsWith('Today ')) {
    return 'Today';
  }
  if (label.startsWith('Yesterday ')) {
    return 'Yesterday';
  }
  return label;
}

String _timeFrom(String label, String fallback) {
  if (label.startsWith('Today ')) {
    return label.replaceFirst('Today ', '');
  }
  if (label.startsWith('Yesterday ')) {
    return label.replaceFirst('Yesterday ', '');
  }
  return fallback;
}

class _CardActivityConfig {
  const _CardActivityConfig({
    required this.label,
    required this.status,
    required this.icon,
    required this.color,
  });

  final String label;
  final ActivityStatus status;
  final IconData icon;
  final Color color;

  factory _CardActivityConfig.fromStatus(WalletCardActivityStatus status) {
    return switch (status) {
      WalletCardActivityStatus.approved => const _CardActivityConfig(
        label: 'Approved',
        status: ActivityStatus.completed,
        icon: Iconsax.card_tick,
        color: Color(0xFF0F8F70),
      ),
      WalletCardActivityStatus.pending => const _CardActivityConfig(
        label: 'Pending',
        status: ActivityStatus.processing,
        icon: Iconsax.clock,
        color: Color(0xFFD18C2F),
      ),
      WalletCardActivityStatus.declined => const _CardActivityConfig(
        label: 'Declined',
        status: ActivityStatus.failed,
        icon: Iconsax.card_slash,
        color: Color(0xFFD04444),
      ),
    };
  }
}
