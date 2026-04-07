import 'package:flutter/material.dart';
import '../../../../constants/text_font_style.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../finance_core/widgets/glass_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// Note: You should navigate to the main App using your preferred approach
// e.g. NavigationService.navigateTo(Routes.mainNav);

class FinanceLoginScreen extends StatefulWidget {
  const FinanceLoginScreen({super.key});

  @override
  State<FinanceLoginScreen> createState() => _FinanceLoginScreenState();
}

class _FinanceLoginScreenState extends State<FinanceLoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: Colors.transparent,
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/splash_auth_bg.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 60.h),
                  // App Logo or Icon
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(20.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: FinanceColors.primary.withValues(alpha: 0.2),
                      ),
                      child: Icon(Icons.account_balance_wallet,
                          size: 64.w, color: FinanceColors.primary),
                    ),
                  ),
                  SizedBox(height: 32.h),

                  Text(
                    'Welcome Back!',
                    style: TextFontStyle.textStylec28cFFFFFFInter700,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Sign in to manage your finances',
                    style: TextFontStyle.textStylec14cFFFFFFInter400
                        .copyWith(color: FinanceColors.textSecondary),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 48.h),

                  GlassCard(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _emailController,
                          hintText: 'Email',
                          icon: Icons.email_outlined,
                        ),
                        SizedBox(height: 16.h),
                        _buildTextField(
                          controller: _passwordController,
                          hintText: 'Password',
                          icon: Icons.lock_outline,
                          isPassword: true,
                        ),
                        SizedBox(height: 24.h),
                        SizedBox(
                          width: double.infinity,
                          height: 56.h,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: FinanceColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              elevation: 8,
                              shadowColor:
                                  FinanceColors.primary.withValues(alpha: 0.5),
                            ),
                            onPressed: () {
                              // Handle Login
                            },
                            child: Text('Sign In',
                                style:
                                    TextFontStyle.textStylec16cFFFFFFInter600),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        TextButton(
                          onPressed: () {
                            // Handle Guest Login
                          },
                          child: Text(
                            'Continue as Guest',
                            style: TextFontStyle.textStylec14cFFFFFFInter400
                                .copyWith(
                              color: FinanceColors.textSecondary,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword && _obscurePassword,
      style: TextFontStyle.textStylec14cFFFFFFInter400,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextFontStyle.textStylec14cFFFFFFInter400
            .copyWith(color: FinanceColors.textSecondary),
        prefixIcon: Icon(icon, color: FinanceColors.textSecondary, size: 20.w),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: FinanceColors.textSecondary,
                  size: 20.w,
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              )
            : null,
        filled: true,
        fillColor: FinanceColors.cardSurface.withValues(alpha: 0.6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: FinanceColors.borderLight, width: 1.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: FinanceColors.borderLight, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: FinanceColors.primary, width: 1.5.w),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 16.h),
      ),
    );
  }
}
