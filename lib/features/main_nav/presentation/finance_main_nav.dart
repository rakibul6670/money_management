import 'package:flutter/material.dart';
import '../../../../constants/text_font_style.dart';
import '../../finance_core/theme/finance_theme.dart';
import '../../dashboard/presentation/dashboard_screen.dart';

class FinanceMainNav extends StatefulWidget {
  const FinanceMainNav({super.key});

  @override
  State<FinanceMainNav> createState() => _FinanceMainNavState();
}

class _FinanceMainNavState extends State<FinanceMainNav> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    Center(
        child: Text("Analytics Screen",
            style: TextStyle(color: Colors.white))), // Fallback Replace
    Center(
        child: Text("Wallet Screen",
            style: TextStyle(color: Colors.white))), // Fallback Replace
    Center(
        child: Text("Debt Data",
            style: TextStyle(color: Colors.white))), // Fallback Replace
    Center(
        child: Text("Settings Screen",
            style: TextStyle(color: Colors.white))), // Fallback Replace
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FinanceColors.background,
      body: _screens[_currentIndex],
      bottomNavigationBar: Theme(
        data: ThemeData(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: FinanceColors.cardSurface,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: FinanceColors.primary,
          unselectedItemColor: FinanceColors.textSecondary,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: TextFontStyle.textStylec12c94A3B8Inter400.copyWith(
              color: FinanceColors.primary, fontWeight: FontWeight.bold),
          unselectedLabelStyle: TextFontStyle.textStylec12c94A3B8Inter400,
          elevation: 20,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_outlined),
              activeIcon: Icon(Icons.analytics),
              label: 'Analytics',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.account_balance_wallet_outlined),
              activeIcon: Icon(Icons.account_balance_wallet),
              label: 'Wallets',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.handshake_outlined),
              activeIcon: Icon(Icons.handshake),
              label: 'Debts',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
