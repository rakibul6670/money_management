import 'package:flutter/material.dart';
import '../../../../constants/text_font_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../finance_core/widgets/glass_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FinanceColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              SizedBox(height: 32.h),
              _buildBalanceCard(),
              SizedBox(height: 32.h),
              _buildActionButtons(),
              SizedBox(height: 32.h),
              Text(
                'Recent Transactions',
                style: TextFontStyle.textStylec18cFFFFFFInter600,
              ),
              SizedBox(height: 16.h),
              _buildTransactionItem('Groceries', '-${45.00}',
                  Icons.shopping_cart, FinanceColors.expense),
              _buildTransactionItem(
                  "Salary", '+${3000.00}', Icons.work, FinanceColors.income),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning,',
              style: TextFontStyle.textStylec14cFFFFFFInter400
                  .copyWith(color: FinanceColors.textSecondary),
            ),
            SizedBox(height: 4.h),
            Text(
              'Alex',
              style: TextFontStyle.textStylec24cFFFFFFInter700,
            ),
          ],
        ),
        CircleAvatar(
          backgroundColor: FinanceColors.primary.withValues(alpha: 0.2),
          radius: 24.r,
          child: Icon(Icons.person, color: FinanceColors.primary, size: 28.w),
        ),
      ],
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [FinanceColors.primary, Color(0xFF3730A3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: FinanceColors.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: Offset(0, 10.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Balance',
            style: TextFontStyle.textStylec14cFFFFFFInter400
                .copyWith(color: Colors.white70),
          ),
          SizedBox(height: 8.h),
          Text(
            '${12450.00}',
            style: TextFontStyle.textStylec28cFFFFFFInter700
                .copyWith(fontSize: 36.sp),
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _CardStats(
                  label: 'Income',
                  amount: '${4500.00}',
                  icon: Icons.arrow_downward,
                  color: FinanceColors.income),
              _CardStats(
                  label: 'Expense',
                  amount: '${1240.00}',
                  icon: Icons.arrow_upward,
                  color: FinanceColors.expense),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionButton(
          icon: Icons.add,
          label: 'Transaction',
          color: FinanceColors.income,
          onTap: () =>
              NavigationService.navigateTo(Routes.addTransactionScreen),
        ),
        _ActionButton(
          icon: Icons.insert_chart,
          label: 'Report',
          color: FinanceColors.expense,
          onTap: () => NavigationService.navigateTo(Routes.reportsScreen),
        ),
        _ActionButton(
          icon: Icons.alarm_add,
          label: 'Alarm',
          color: Colors.blueAccent,
          onTap: () => NavigationService.navigateTo(Routes.alarmScreen),
        ),
        _ActionButton(
          icon: Icons.more_horiz,
          label: 'More',
          color: FinanceColors.textSecondary,
        ),
      ],
    );
  }

  Widget _buildTransactionItem(
      String title, String amount, IconData icon, Color amountColor) {
    return GlassCard(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      margin: EdgeInsets.only(bottom: 16.h),
      borderRadius: 16,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: amountColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: amountColor, size: 24.w),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextFontStyle.textStylec14cFFFFFFInter400
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4.h),
                Text(
                  'Today, 10:00 AM',
                  style: TextFontStyle.textStylec12c94A3B8Inter400,
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextFontStyle.textStylec14cFFFFFFInter400
                .copyWith(color: amountColor, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, color: color, size: 28.w),
          ),
          SizedBox(height: 8.h),
          Text(label, style: TextFontStyle.textStylec12c94A3B8Inter400),
        ],
      ),
    );
  }
}

class _CardStats extends StatelessWidget {
  final String label;
  final String amount;
  final IconData icon;
  final Color color;

  const _CardStats({
    required this.label,
    required this.amount,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: color, size: 16.w),
        ),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextFontStyle.textStylec12c94A3B8Inter400
                    .copyWith(color: Colors.white70)),
            SizedBox(height: 4.h),
            Text(amount,
                style: TextFontStyle.textStylec14cFFFFFFInter400
                    .copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}

// class _ActionButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;

//   const _ActionButton({
//     required this.icon,
//     required this.label,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           padding: EdgeInsets.all(16.w),
//           decoration: BoxDecoration(
//             color: FinanceColors.cardSurface,
//             borderRadius: BorderRadius.circular(16.r),
//             border: Border.all(color: FinanceColors.borderLight, width: 1.w),
//           ),
//           child: Icon(icon, color: color, size: 28.w),
//         ),
//         SizedBox(height: 8.h),
//         Text(
//           label,
//           style: TextFontStyle.textStylec12c94A3B8Inter400,
//         ),
//       ],
//     );
//   }
// }
