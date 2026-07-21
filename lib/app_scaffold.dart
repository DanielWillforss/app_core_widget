import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ScaffoldController extends ChangeNotifier {
  String? _title;
  Widget? _floatingActionButton;
  Widget? _bottomNavBar;
  VoidCallback? _reloadCallback;

  String? get title => _title;
  Widget? get floatingActionButton => _floatingActionButton;
  Widget? get bottomNavBar => _bottomNavBar;
  VoidCallback? get reloadCallback => _reloadCallback;

  void setScaffold({
    String? title,
    Widget? floatingActionButton,
    Widget? bottomNavBar,
    VoidCallback? reloadCallback,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _title = title;
      _floatingActionButton = floatingActionButton;
      _bottomNavBar = bottomNavBar;
      _reloadCallback = reloadCallback;
      notifyListeners();
    });
  }

  void setTitle(String? title) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _title = title;
      notifyListeners();
    });
  }

  void setFloatingActionButton(Widget? floatingActionButton) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _floatingActionButton = floatingActionButton;
      notifyListeners();
    });
  }

  void setBottomNavBar(Widget? bottomNavBar) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bottomNavBar = bottomNavBar;
      notifyListeners();
    });
  }

  void setReloadCallback(VoidCallback? reloadCallback) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _reloadCallback = reloadCallback;
      notifyListeners();
    });
  }

  void disposeScaffold() {
    _title = null;
    _floatingActionButton = null;
    _bottomNavBar = null;
    _reloadCallback = null;
    notifyListeners();
  }
}

class AppScaffold extends StatelessWidget {
  final String appTitle;
  final Widget home;

  const AppScaffold({super.key, required this.appTitle, required this.home});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ScaffoldController(),
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(context.watch<ScaffoldController>().title ?? appTitle),
            actions: [
              IconButton(
                icon: const Icon(Icons.replay_outlined),

                onPressed: context.read<ScaffoldController>().reloadCallback,
              ),
            ],
          ), // global, defined once
          body: home,
          floatingActionButton: context
              .watch<ScaffoldController>()
              .floatingActionButton,
          bottomNavigationBar: context.watch<ScaffoldController>().bottomNavBar,
        ),
      ),
    );
  }
}