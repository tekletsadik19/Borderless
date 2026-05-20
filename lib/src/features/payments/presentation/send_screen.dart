import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/widgets/send_contact_list.dart';
import 'package:borderless/src/features/payments/presentation/widgets/send_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SendScreen extends StatelessWidget {
  const SendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: const SendHeader(),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
              child: const SendContactList(),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 104.h)),
        ],
      ),
    );
  }
}
