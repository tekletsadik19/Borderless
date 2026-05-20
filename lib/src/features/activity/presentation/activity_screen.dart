import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/activity/presentation/activity_transaction.dart';
import 'package:borderless/src/features/activity/presentation/widgets/activity_filter_bar.dart';
import 'package:borderless/src/features/activity/presentation/widgets/activity_header.dart';
import 'package:borderless/src/features/activity/presentation/widgets/activity_summary_strip.dart';
import 'package:borderless/src/features/activity/presentation/widgets/activity_transaction_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  var _filter = ActivityFilter.all;

  List<ActivityTransaction> get _filteredTransactions {
    return activityTransactions
        .where((item) => item.matchesFilter(_filter))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredTransactions = _filteredTransactions;

    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: const ActivityHeader(),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
              child: const ActivitySummaryStrip(),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: ActivityFilterBar(
                selectedFilter: _filter,
                onSelected: (filter) => setState(() => _filter = filter),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
              child: ActivityTransactionList(
                transactions: filteredTransactions,
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 96.h)),
        ],
      ),
    );
  }
}
