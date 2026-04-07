import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../constants/text_font_style.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../finance_core/widgets/glass_card.dart';

class AlarmScreen extends StatefulWidget {
  const AlarmScreen({super.key});

  @override
  State<AlarmScreen> createState() => _AlarmScreenState();
}

class _AlarmScreenState extends State<AlarmScreen> {
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  final TextEditingController purposeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FinanceColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.white),
        title: Text('Add Alarm/Target',
            style: TextFontStyle.textStylec18cFFFFFFInter600),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Set a Reminder for Target Date',
                style: TextFontStyle.textStylec16cFFFFFFInter600,
              ),
              SizedBox(height: 24.h),
              GlassCard(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.calendar_today,
                          color: FinanceColors.primary),
                      title: Text(
                        'Target Date: ${selectedDate.toLocal().toString().split(' ')[0]}',
                        style: TextFontStyle.textStylec14cFFFFFFInter400,
                      ),
                      trailing:
                          Icon(Icons.edit, color: Colors.white54, size: 20),
                      onTap: () async {
                        DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDate,
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null && picked != selectedDate) {
                          setState(() => selectedDate = picked);
                        }
                      },
                    ),
                    Divider(color: Colors.white24),
                    ListTile(
                      leading:
                          Icon(Icons.access_time, color: FinanceColors.income),
                      title: Text(
                        'Alert Time: ${selectedTime.format(context)}',
                        style: TextFontStyle.textStylec14cFFFFFFInter400,
                      ),
                      trailing:
                          Icon(Icons.edit, color: Colors.white54, size: 20),
                      onTap: () async {
                        TimeOfDay? picked = await showTimePicker(
                          context: context,
                          initialTime: selectedTime,
                        );
                        if (picked != null) {
                          setState(() => selectedTime = picked);
                        }
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),
              Text('Alarm Purpose',
                  style: TextFontStyle.textStylec16cFFFFFFInter600),
              SizedBox(height: 16.h),
              GlassCard(
                padding: EdgeInsets.all(16.w),
                child: TextField(
                  controller: purposeController,
                  style: TextFontStyle.textStylec14cFFFFFFInter400,
                  decoration: InputDecoration(
                    hintText: 'E.g. Pay Internet Bill',
                    hintStyle: TextFontStyle.textStylec14cFFFFFFInter400
                        .copyWith(color: Colors.white54),
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(height: 64.h),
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
                    // Logic to schedule local notification alarm
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(
                              'Alarm set for ${selectedDate.toLocal().toString().split(' ')[0]} at ${selectedTime.format(context)}')),
                    );
                    Navigator.pop(context);
                  },
                  child: Text('Set Alarm',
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
