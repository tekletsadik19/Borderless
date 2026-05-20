import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum ActivityFilter { all, income, outgoing, exchange, pending }

enum ActivityStatus { completed, processing, underReview, failed }

enum ActivityType { income, outgoing, exchange }

extension ActivityFilterCopy on ActivityFilter {
  String get label {
    switch (this) {
      case ActivityFilter.all:
        return 'All';
      case ActivityFilter.income:
        return 'Income';
      case ActivityFilter.outgoing:
        return 'Outgoing';
      case ActivityFilter.exchange:
        return 'Exchange';
      case ActivityFilter.pending:
        return 'Pending';
    }
  }
}

class ActivityTransaction {
  const ActivityTransaction({
    required this.title,
    required this.subtitle,
    required this.dateGroup,
    required this.time,
    required this.primaryAmount,
    required this.type,
    required this.status,
    required this.reference,
    required this.icon,
    required this.iconColor,
    required this.iconBackgroundColor,
    this.secondaryAmount,
    this.fee,
    this.rate,
  });

  final String title;
  final String subtitle;
  final String dateGroup;
  final String time;
  final String primaryAmount;
  final String? secondaryAmount;
  final ActivityType type;
  final ActivityStatus status;
  final String reference;
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final String? fee;
  final String? rate;

  bool matchesFilter(ActivityFilter filter) {
    switch (filter) {
      case ActivityFilter.all:
        return true;
      case ActivityFilter.income:
        return type == ActivityType.income;
      case ActivityFilter.outgoing:
        return type == ActivityType.outgoing;
      case ActivityFilter.exchange:
        return type == ActivityType.exchange;
      case ActivityFilter.pending:
        return status == ActivityStatus.processing ||
            status == ActivityStatus.underReview;
    }
  }

  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return true;
    }

    return [
      title,
      subtitle,
      dateGroup,
      time,
      primaryAmount,
      secondaryAmount,
      reference,
      fee,
      rate,
      status.label,
    ].whereType<String>().any(
      (value) => value.toLowerCase().contains(normalized),
    );
  }
}

extension ActivityStatusCopy on ActivityStatus {
  String get label {
    switch (this) {
      case ActivityStatus.completed:
        return 'Completed';
      case ActivityStatus.processing:
        return 'Processing';
      case ActivityStatus.underReview:
        return 'Under review';
      case ActivityStatus.failed:
        return 'Failed';
    }
  }

  Color get color {
    switch (this) {
      case ActivityStatus.completed:
        return const Color(0xFF0F8F70);
      case ActivityStatus.processing:
        return const Color(0xFF2B7FC1);
      case ActivityStatus.underReview:
        return const Color(0xFFD18C2F);
      case ActivityStatus.failed:
        return const Color(0xFFD04444);
    }
  }
}

const activityTransactions = <ActivityTransaction>[
  ActivityTransaction(
    title: 'Salary deposit',
    subtitle: 'Partner bank top-up',
    dateGroup: 'Today',
    time: '09:42',
    primaryAmount: '+1,250.00 USD',
    type: ActivityType.income,
    status: ActivityStatus.completed,
    reference: 'REF BDL-2841',
    fee: 'Fee 0.00 USD',
    icon: FluentIcons.arrow_download_24_regular,
    iconColor: Color(0xFF0F8F70),
    iconBackgroundColor: Color(0xFFEAF8F3),
  ),
  ActivityTransaction(
    title: 'USD to ETB',
    subtitle: 'FX conversion booked',
    dateGroup: 'Today',
    time: '08:15',
    primaryAmount: '-250.00 USD',
    secondaryAmount: '+13,905.00 ETB',
    type: ActivityType.exchange,
    status: ActivityStatus.completed,
    reference: 'FXQ-7G42',
    fee: 'Fee 1.25 USD',
    rate: '1 USD = 55.62 ETB',
    icon: FluentIcons.arrow_swap_24_regular,
    iconColor: Color(0xFF2B7FC1),
    iconBackgroundColor: Color(0xFFEAF4FC),
  ),
  ActivityTransaction(
    title: 'Family transfer',
    subtitle: 'Payout to Addis Ababa',
    dateGroup: 'Yesterday',
    time: '19:41',
    primaryAmount: '-8,500.00 ETB',
    type: ActivityType.outgoing,
    status: ActivityStatus.processing,
    reference: 'PAY-92K8',
    fee: 'Fee 45.00 ETB',
    icon: FluentIcons.arrow_upload_24_regular,
    iconColor: Color(0xFFD04444),
    iconBackgroundColor: Color(0xFFFCEEEE),
  ),
  ActivityTransaction(
    title: 'Withdrawal',
    subtitle: 'ACH to Chase ending 4481',
    dateGroup: 'Yesterday',
    time: '14:22',
    primaryAmount: '-400.00 USD',
    type: ActivityType.outgoing,
    status: ActivityStatus.underReview,
    reference: 'WDR-31M6',
    fee: 'Fee 0.40 USD',
    icon: FluentIcons.building_bank_24_regular,
    iconColor: Color(0xFFD18C2F),
    iconBackgroundColor: Color(0xFFFFF5E4),
  ),
  ActivityTransaction(
    title: 'USD top-up',
    subtitle: 'Debit card funding',
    dateGroup: 'May 16',
    time: '09:00',
    primaryAmount: '+300.00 USD',
    type: ActivityType.income,
    status: ActivityStatus.completed,
    reference: 'TOP-8B10',
    fee: 'Fee 0.90 USD',
    icon: FluentIcons.wallet_24_regular,
    iconColor: Color(0xFF0F8F70),
    iconBackgroundColor: Color(0xFFEAF8F3),
  ),
  ActivityTransaction(
    title: 'Card authorization',
    subtitle: 'Hotel pre-authorization',
    dateGroup: 'May 16',
    time: '07:18',
    primaryAmount: '-98.00 USD',
    type: ActivityType.outgoing,
    status: ActivityStatus.failed,
    reference: 'AUT-77Q2',
    fee: 'No fee',
    icon: FluentIcons.dismiss_circle_24_regular,
    iconColor: Color(0xFFD04444),
    iconBackgroundColor: Color(0xFFFCEEEE),
  ),
];
