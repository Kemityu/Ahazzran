import 'package:app/vues/components/topbar.dart';
import 'package:app/vues/screens/profil/ProfileView.dart';
import '../components/navbar.dart';
import 'menu/MenuView.dart';
import '../utils/color.dart';
import 'package:flutter/material.dart';

class Homeview extends StatefulWidget {
  Homeview({super.key});

  @override
  _Homeview createState() => _Homeview();
}

class _Homeview extends State<Homeview> {
  late Widget currentWidget;

  @override
  void initState() {
    super.initState();
    currentWidget = MenuView();
  }

  void _toggleWidget(Widget newWidget) {
    setState(() {
      currentWidget = newWidget;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isProfileView = currentWidget is ProfileView;

    return Scaffold(
      backgroundColor: UtilsColors.backgroundColor,
      bottomNavigationBar: isProfileView
          ? null
          : NavbarComponent(currentWidget: (value) => _toggleWidget(value)),
      body: Column(
        children: [
          if (!isProfileView)
            TopbarComponent(
              currentWidget: currentWidget,
            ),
          Expanded(child: currentWidget),
        ],
      ),
    );
  }
}