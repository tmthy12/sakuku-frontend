import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sakuku_desktop/layout/main_layout.dart';
import 'package:sakuku_desktop/pages/auth/controller/auth_controller.dart';
import 'package:sakuku_desktop/pages/auth/login_page.dart';
import 'package:sakuku_desktop/pages/businessSetup/business_setup_page.dart';
import 'package:sakuku_desktop/pages/controller/business_controller.dart';

class AppEntryPage extends StatefulWidget {
  const AppEntryPage({super.key});

  @override
  State<AppEntryPage> createState() => _AppEntryPageState();
}

class _AppEntryPageState extends State<AppEntryPage> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(milliseconds: 600));

    final auth = context.read<AuthController>();
    final business = context.read<BusinessController>();

    await auth.checkSession();
    if (!mounted) return;

    if (auth.isLoggedIn && auth.hasBusiness) {
      await business.loadBusiness();
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    print("APP ENTRY BUILD");
    if (isLoading) {
      print("LOADING");
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (!auth.isLoggedIn) {
      return const LoginPage();
    }

    if (!auth.hasBusiness) {
      return const BusinessSetupPage();
    }

    return const MainLayout();
  }
}
