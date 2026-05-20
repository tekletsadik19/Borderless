import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';

class SendToBankScreen extends StatefulWidget {
  const SendToBankScreen({super.key});

  @override
  State<SendToBankScreen> createState() => _SendToBankScreenState();
}

class _SendToBankScreenState extends State<SendToBankScreen> {
  final _searchController = TextEditingController();
  var _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearch)
      ..dispose();
    super.dispose();
  }

  void _onSearch() {
    final q = _searchController.text.trim().toLowerCase();
    if (q != _query) setState(() => _query = q);
  }

  List<_Bank> get _filtered {
    if (_query.isEmpty) return _Bank.all;
    return _Bank.all
        .where(
          (b) =>
              b.name.toLowerCase().contains(_query) ||
              b.code.toLowerCase().contains(_query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final banks = _filtered;

    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: _SendToBankAppBar(),
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          // ── Search ─────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
              child: _SearchField(controller: _searchController),
            ),
          ),

          // ── Banks grid ─────────────────────────────────
          if (banks.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => _BankCard(bank: banks[i]),
                  childCount: banks.length,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10.w,
                  mainAxisSpacing: 10.h,
                  mainAxisExtent: 108.h,
                ),
              ),
            ),

          // ── Empty state ─────────────────────────────────
          if (banks.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 48.r,
                      color: const Color(0xFFCBD5E1),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'No banks found',
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFF8FA5B5),
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      'Try a different name or code',
                      style: AppTheme.outfit(
                        TextStyle(
                          color: const Color(0xFFB4C6D2),
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          SliverToBoxAdapter(child: SizedBox(height: 40.h)),
        ],
      ),
    );
  }
}

// ─── App bar ─────────────────────────────────────────

class _SendToBankAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(58.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppTheme.pageBackground,
      toolbarHeight: preferredSize.height,
      titleSpacing: 0,
      leadingWidth: 50.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 8.w),
        child: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: HugeIcon(
            icon: HugeIcons.strokeRoundedArrowLeft02,
            color: const Color(0xFF1C3142),
            size: 21.r,
            strokeWidth: 1.9,
          ),
        ),
      ),
      title: Text(
        'Send to Bank',
        style: AppTheme.outfit(
          TextStyle(
            color: const Color(0xFF1C3142),
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            height: 1,
          ),
        ),
      ),
    );
  }
}

// ─── Search field ─────────────────────────────────────

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      padding: EdgeInsets.symmetric(horizontal: 13.w),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF2F5),
        borderRadius: BorderRadius.circular(12.r),
       
      ),
      child: Row(
        children: [
          HugeIcon(
            icon: HugeIcons.strokeRoundedSearch01,
            color: const Color(0xFF8FA5B5),
            size: 17.r,
            strokeWidth: 1.8,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              controller: controller,
              cursorColor: const Color(0xFF1C3142),
              textInputAction: TextInputAction.search,
              style: AppTheme.outfit(
                TextStyle(
                  color: const Color(0xFF1C3142),
                  fontSize: 12.2.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.15,
                ),
              ),
              decoration: InputDecoration(
                hintText: 'Search banks…',
                hintStyle: AppTheme.outfit(
                  TextStyle(
                    color: const Color(0xFF8FA5B5),
                    fontSize: 12.2.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.15,
                  ),
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section label ────────────────────────────────────

// ─── Bank card ────────────────────────────────────────

class _BankCard extends StatelessWidget {
  const _BankCard({required this.bank});

  final _Bank bank;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.fromLTRB(8.w, 13.h, 8.w, 10.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Logo circle ───────────────────────────
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: bank.color.withValues(alpha: 0.10),
                  ),
                  child: Center(
                    child: Text(
                      bank.code,
                      style: AppTheme.outfit(
                        TextStyle(
                          color: bank.color,
                          fontSize: bank.code.length > 2 ? 8.6.sp : 11.sp,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                          height: 1,
                        ),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                // ── Bank name ────────────────────────────
                Text(
                  bank.name,
                  style: AppTheme.outfit(
                    TextStyle(
                      color: const Color(0xFF1C3142),
                      fontSize: 9.2.sp,
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                    ),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Bank data ────────────────────────────────────────

class _Bank {
  const _Bank(this.name, this.code, this.color);

  final String name;
  final String code;
  final Color color;

  static const all = <_Bank>[
    _Bank('Commercial Bank of Ethiopia', 'CBE', Color(0xFF006F3C)),
    _Bank('Dashen Bank', 'DB', Color(0xFF003087)),
    _Bank('Awash Bank', 'AWB', Color(0xFF0072CE)),
    _Bank('Bank of Abyssinia', 'BoA', Color(0xFF8B1A1A)),
    _Bank('Abay Bank', 'ABY', Color(0xFF2E7D32)),
    _Bank('Bunna Bank', 'BNB', Color(0xFF6A1B9A)),
    _Bank('Enat Bank', 'ENB', Color(0xFFAD1457)),
    _Bank('Oromia Bank', 'OIB', Color(0xFF6D4C41)),
    _Bank('Berhan Bank', 'BRB', Color(0xFF1565C0)),
    _Bank('United Bank', 'UTB', Color(0xFFE65100)),
    _Bank('Zemen Bank', 'ZMB', Color(0xFF4A148C)),
    _Bank('NIB Bank', 'NIB', Color(0xFF00695C)),
  ];
}
