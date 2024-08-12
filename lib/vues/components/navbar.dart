import 'package:app/vues/screens/classement/ClassementView.dart';
import 'package:app/vues/screens/contes/ContesView.dart';
import 'package:app/vues/screens/profil/ProfileView.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

import '../screens/menu/MenuView.dart';
import '../utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';

class NavbarComponent extends StatefulWidget {
  final ValueChanged<Widget> currentWidget;

  NavbarComponent({super.key, required this.currentWidget});

  _NavbarComponent createState() => _NavbarComponent();
}

class _NavbarComponent extends State<NavbarComponent> {
  List<Widget> views = [MenuView(), ContesView(), ClassementView(), ProfileView()];
  int _selectedItemPosition = 0;

  // SnakeShape snakeShape = SnakeShape.circle;

  selectWidget(int i) {
    setState(() {
      _selectedItemPosition = i;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WaterDropNavBar(
        backgroundColor: UtilsColors.myBlueS,
        waterDropColor: UtilsColors.backgroundColor,
        bottomPadding: 10,
        onItemSelected: (index) {
          selectWidget(index);
          widget.currentWidget(views.elementAt(index));
          // pageController.animateToPage(_selectedItemPosition,
          //     duration: const Duration(milliseconds: 400),
          //     curve: Curves.easeOutQuad);
        },
        selectedIndex: _selectedItemPosition,
        barItems: [
          BarItem(
              filledIcon: Icons.home_rounded,
              outlinedIcon: Icons.home_outlined),
          BarItem(
            filledIcon: Icons.article,
            outlinedIcon: Icons.article_outlined,
          ),
          BarItem(
            filledIcon: Icons.bar_chart_rounded,
            outlinedIcon: Icons.bar_chart_outlined,
          ),
          BarItem(
            filledIcon: Icons.person_2_rounded,
            outlinedIcon: Icons.person_2_outlined,
          ),
        ],
      );
    
    
    
    /* SnakeNavigationBar.gradient(
      backgroundGradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [UtilsColors.myBlueS, UtilsColors.myBlueS]),
      behaviour: SnakeBarBehaviour.floating,
      snakeShape: SnakeShape.circle,
      snakeViewGradient: LinearGradient(colors: [UtilsColors.white, UtilsColors.white]),
      selectedItemGradient: LinearGradient(colors: [UtilsColors.myBlueS, UtilsColors.myBlueS]),
      unselectedItemGradient: LinearGradient(colors: [UtilsColors.white, UtilsColors.white]),
      showUnselectedLabels: true,
      //showSelectedLabels: true,

      currentIndex: _selectedItemPosition,
      onTap: (index) =>
          {selectWidget(index), widget.currentWidget(views.elementAt(index))},
      items: [
        BottomNavigationBarItem(
            icon: Icon(Icons.notifications), label: 'tickets'),
        BottomNavigationBarItem(
            icon: Icon(Icons.notifications), label: 'calendar'),
        BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'home'),
      ],
    );*/
  }
}
