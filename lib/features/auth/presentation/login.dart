import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:template_flutter/common_widgets/custom_toast.dart';
import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/custom_text_button.dart';
import '../../../common_widgets/custom_textform_field.dart';
import '/constants/text_font_style.dart';
import '/constants/validator.dart';
import '/helpers/all_routes.dart';
import '/helpers/navigation_service.dart';
import '/helpers/ui_helpers.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formkey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        // Simulate backend API call
        //  await Future.delayed(const Duration(seconds: 2));

        log("Login Successful");

        customToastMessage('Success', "You have sucessfully logged in");
        NavigationService.navigateTo(Routes.dashboardScreen);
      } catch (e) {
        customToastMessage("Failed", "Login failed. Please try again.");
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _emailController.text = "test@example.com";
    _passController.text = "password123";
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
          child: Padding(
            padding: EdgeInsets.all(
              UIHelper.kDefaulutPadding(),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  UIHelper.verticalSpace(40.h),
                  UIHelper.verticalSpace(40.h),

                  // Title
                  Text(
                    "Welcome Back",
                    style: TextFontStyle.textStylec28cFFFFFFInter700,
                  ),

                  UIHelper.verticalSpace(8.h),

                  Text(
                    "Please sign in to your account",
                    style: TextFontStyle.textStylec14cFFFFFFInter400,
                    textAlign: TextAlign.center,
                  ),

                  UIHelper.verticalSpace(40.h),

                  Form(
                    key: _formkey,
                    child: Column(
                      children: [
                        // Email Field
                        CustomTextFormField(
                          validator: emailValidator,
                          controller: _emailController,
                          hintText: "Enter email or phone number",
                          labelText: "Email or Phone Number",
                          prefixIcon: Icons.email_outlined,
                          textInputAction: TextInputAction.next,
                          style: TextFontStyle.textStylec14cFFFFFFInter400,
                          hintStyle: TextFontStyle.textStylec14cFFFFFFInter400
                              .copyWith(color: Colors.white70),
                          labelStyle: TextFontStyle.textStylec14cFFFFFFInter400
                              .copyWith(color: Colors.white70),
                          iconColor: Colors.white70,
                          filled: true,
                          fillColor: Colors.white.withValues(alpha: .1),
                        ),

                        UIHelper.verticalSpace(16.h),

                        // Password Field
                        CustomTextFormField(
                          validator: passwordValidator,
                          isPassword: true,
                          controller: _passController,
                          hintText: "Enter password",
                          labelText: "Password",
                          prefixIcon: Icons.lock_outline,
                          textInputAction: TextInputAction.done,
                          style: TextFontStyle.textStylec14cFFFFFFInter400,
                          hintStyle: TextFontStyle.textStylec14cFFFFFFInter400
                              .copyWith(color: Colors.white70),
                          labelStyle: TextFontStyle.textStylec14cFFFFFFInter400
                              .copyWith(color: Colors.white70),
                          iconColor: Colors.white70,
                          filled: true,
                          fillColor: Colors.white.withValues(alpha: .1),
                        ),

                        UIHelper.verticalSpace(16.h),

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: CustomTexButton(
                            onPressed: () {
                              NavigationService.navigateTo(
                                  Routes.forgotPWScreen);
                            },
                            title: "Forgot password?",
                            textStyle: TextFontStyle.textStylec14cFFFFFFInter400
                                .copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white,
                            ),
                          ),
                        ),

                        UIHelper.verticalSpace(40.h),

                        // Login Button
                        customButton(
                          onPressed: _isLoading ? null : _login,
                          title: _isLoading ? "Signing In..." : "Sign In",
                          isLoading: _isLoading,
                        ),

                        UIHelper.verticalSpace(16.h),

                        TextButton(
                          onPressed: () {
                            NavigationService.navigateToReplacement(
                                Routes.dashboardScreen);
                          },
                          child: Text(
                            "Continue as Guest",
                            style: TextFontStyle.textStylec14cFFFFFFInter400
                                .copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  UIHelper.verticalSpace(40.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextFontStyle.textStylec14cFFFFFFInter400,
                      ),
                      GestureDetector(
                        onTap: () {
                          NavigationService.navigateTo(Routes.signUpScreen);
                        },
                        child: Text(
                          "Sign Up",
                          style: TextFontStyle.textStylec14cFFFFFFInter400
                              .copyWith(
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
