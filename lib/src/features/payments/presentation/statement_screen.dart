import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/widgets/statement/statement_app_bar.dart';
import 'package:borderless/src/features/payments/presentation/widgets/statement/statement_date_range_card.dart';
import 'package:borderless/src/features/payments/presentation/widgets/statement/statement_options_card.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// ── Public enums (referenced by StatementOptionsCard) ────────────────────────

enum StmtFormat { pdf, csv, excel }

enum StmtWallet { all, usd, etb }

// ── Screen ────────────────────────────────────────────────────────────────────

class StatementScreen extends StatefulWidget {
  const StatementScreen({super.key});

  @override
  State<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends State<StatementScreen> {
  // ── State ──────────────────────────────────────────────
  late DateTimeRange _dateRange;
  StatementPreset? _activePreset = StatementPreset.thisMonth;
  StmtFormat _format = StmtFormat.pdf;
  StmtWallet _wallet = StmtWallet.all;

  @override
  void initState() {
    super.initState();
    // Initialise to "this month" range
    _dateRange = StatementPreset.thisMonth.resolve(DateTime.now());
  }

  // ── Handlers ───────────────────────────────────────────

  void _onDateRangeChanged(DateTimeRange range) {
    setState(() {
      _dateRange = range;
    });
  }

  void _onPresetSelected(StatementPreset preset) {
    setState(() => _activePreset = preset);
  }

  void _onFormatChanged(StmtFormat fmt) {
    setState(() => _format = fmt);
  }

  void _onWalletChanged(StmtWallet w) {
    setState(() => _wallet = w);
  }

  void _download() {
    final ext = switch (_format) {
      StmtFormat.pdf => 'PDF',
      StmtFormat.csv => 'CSV',
      StmtFormat.excel => 'Excel',
    };
    final wallet = switch (_wallet) {
      StmtWallet.all => 'all wallets',
      StmtWallet.usd => 'USD wallet',
      StmtWallet.etb => 'ETB wallet',
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Downloading $ext statement for $wallet…'),
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: const StatementAppBar(),
      bottomNavigationBar: _StatementBottomBar(onDownload: _download),
      body: CustomScrollView(
        slivers: [
          // ── Date range card ──────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              child: StatementDateRangeCard(
                dateRange: _dateRange,
                onDateRangeChanged: _onDateRangeChanged,
                activePreset: _activePreset,
                onPresetSelected: _onPresetSelected,
              ),
            ),
          ),

          // ── Options card (format + wallet) ───────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              child: StatementOptionsCard(
                format: _format,
                wallet: _wallet,
                onFormatChanged: _onFormatChanged,
                onWalletChanged: _onWalletChanged,
              ),
            ),
          ),

          // ── Bottom spacer so content clears the bottom bar ─
          SliverToBoxAdapter(child: SizedBox(height: 110.h)),
        ],
      ),
    );
  }
}

// ─── Bottom bar ─────────────────────────────────────────────────────────────

class _StatementBottomBar extends StatelessWidget {
  const _StatementBottomBar({required this.onDownload});

  final VoidCallback onDownload;

  static const _navy = Color(0xFF1C3142);
  static const _borderColor = Color(0xFFF0F4F7);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: _borderColor, width: 1)),
        ),
        padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
        child: SizedBox(
          height: 50.h,
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: onDownload,
            style: FilledButton.styleFrom(
              backgroundColor: _navy,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25.r),
              ),
              textStyle: AppTheme.outfit(
                TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
            ),
            icon: Icon(
              FluentIcons.arrow_download_24_regular,
              size: 18.r,
            ),
            label: const Text('Download statement'),
          ),
        ),
      ),
    );
  }
}
