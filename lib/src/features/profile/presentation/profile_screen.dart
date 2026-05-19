import 'package:borderless/src/features/profile/presentation/widgets/profile_aurora_header.dart';
import 'package:borderless/src/features/profile/presentation/widgets/profile_menu_section.dart';
import 'package:borderless/src/features/profile/presentation/widgets/profile_overview_card.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: ProfileAuroraHeader()),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
            child: const ProfileOverviewCard(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: ProfileMenuSection(
              items: const [
                ProfileMenuItemData(
                  title: 'Personal details',
                  subtitle: 'Name, phone, email',
                  icon: FluentIcons.person_accounts_24_regular,
                  color: Color(0xFF2B7FC1),
                ),
                ProfileMenuItemData(
                  title: 'Verification',
                  subtitle: 'Identity approved',
                  icon: FluentIcons.shield_checkmark_24_regular,
                  color: Color(0xFF0F8F70),
                ),
                ProfileMenuItemData(
                  title: 'Statements',
                  subtitle: 'Monthly wallet records',
                  icon: FluentIcons.document_text_24_regular,
                  color: Color(0xFF5A7A90),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: ProfileMenuSection(
              items: const [
                ProfileMenuItemData(
                  title: 'Security',
                  subtitle: 'Passcode, biometrics',
                  icon: FluentIcons.lock_closed_24_regular,
                  color: Color(0xFF1C3142),
                ),
                ProfileMenuItemData(
                  title: 'Devices',
                  subtitle: '1 trusted device',
                  icon: FluentIcons.fingerprint_24_regular,
                  color: Color(0xFF8B6AB8),
                ),
                ProfileMenuItemData(
                  title: 'Limits',
                  subtitle: 'Daily transfer controls',
                  icon: FluentIcons.payment_24_regular,
                  color: Color(0xFFD18C2F),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: ProfileMenuSection(
              items: const [
                ProfileMenuItemData(
                  title: 'Help center',
                  subtitle: 'Support and disputes',
                  icon: FluentIcons.headset_24_regular,
                  color: Color(0xFF2B7FC1),
                ),
                ProfileMenuItemData(
                  title: 'Legal documents',
                  subtitle: 'Terms and privacy',
                  icon: FluentIcons.document_24_regular,
                  color: Color(0xFF5A7A90),
                ),
                ProfileMenuItemData(
                  title: 'Sign out',
                  subtitle: 'End this session',
                  icon: FluentIcons.sign_out_24_regular,
                  color: Color(0xFFD04444),
                  isDestructive: true,
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 96.h)),
      ],
    );
  }
}
