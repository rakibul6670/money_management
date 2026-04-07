import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constants/text_font_style.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../finance_core/widgets/glass_card.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  bool isIncome = false;
  final TextEditingController amountController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  String selectedCategory = 'Category';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FinanceColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.white),
        title: Text(
          'Add Transaction',
          style: TextFontStyle.textStylec18cFFFFFFInter600,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Toggle Income/Expense
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isIncome = false),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: !isIncome
                              ? FinanceColors.expense
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: FinanceColors.expense),
                        ),
                        child: Center(
                          child: Text(
                            'Expense',
                            style: TextFontStyle.textStylec14cFFFFFFInter400
                                .copyWith(
                              fontWeight: !isIncome
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isIncome = true),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        decoration: BoxDecoration(
                          color: isIncome
                              ? FinanceColors.income
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: FinanceColors.income),
                        ),
                        child: Center(
                          child: Text(
                            'Income',
                            style: TextFontStyle.textStylec14cFFFFFFInter400
                                .copyWith(
                              fontWeight: isIncome
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),

              // Inputs
              GlassCard(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  children: [
                    TextField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      style: TextFontStyle.textStylec28cFFFFFFInter700
                          .copyWith(fontSize: 32.sp),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.attach_money,
                            color: Colors.white70, size: 32.w),
                        hintText: '0.00',
                        hintStyle: TextFontStyle.textStylec28cFFFFFFInter700
                            .copyWith(fontSize: 32.sp, color: Colors.white24),
                        border: InputBorder.none,
                      ),
                    ),
                    Divider(color: Colors.white24),
                    SizedBox(height: 12.h),
                    TextField(
                      controller: titleController,
                      style: TextFontStyle.textStylec14cFFFFFFInter400,
                      decoration: InputDecoration(
                        hintText: 'Title',
                        hintStyle: TextFontStyle.textStylec14cFFFFFFInter400
                            .copyWith(color: Colors.white54),
                        border: InputBorder.none,
                        icon: Icon(Icons.edit, color: Colors.white70),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.h),

              // Dropdown categories options
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedCategory,
                    dropdownColor: FinanceColors.cardSurface,
                    isExpanded: true,
                    icon: Icon(Icons.arrow_drop_down, color: Colors.white),
                    items: [
                      'Category',
                      'Food',
                      'Transport',
                      'Entertainment',
                      'Salary',
                      'Shopping'
                    ].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value,
                            style: TextFontStyle.textStylec14cFFFFFFInter400),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedCategory = newValue!;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: 48.h),

              // Save Button
              SizedBox(
                height: 56.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: FinanceColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  onPressed: () {
                    // Action to save
                    Navigator.pop(context);
                  },
                  child: Text('Save',
                      style: TextFontStyle.textStylec16cFFFFFFInter600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
