import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:gdg_ica/features/home/presentation/views/views.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;

    return Column(
      children: [
        ButtonsTabBar(
          controller: _tabController,
          // Customize the appearance and behavior of the tab bar
          backgroundColor: Color(0xff005EFF),
          unselectedBackgroundColor: isDarkTheme == Brightness.light
              ? Color(0xffF5F5F5)
              : Color(0xff303030),
          radius: 100,
          contentPadding: EdgeInsets.symmetric(horizontal: 15),
          labelStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(
            color: isDarkTheme == Brightness.light
                ? Color(0xff303030)
                : Color(0xffF5F5F5),
            fontWeight: FontWeight.bold,
          ),
          tabs: [
            Tab(text: 'All'),
            Tab(text: 'Comunidad'),
            Tab(text: 'Eventos'),
            Tab(text: 'Patrocinadores'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              AllView(tabController: _tabController),
              ComunityView(),
              EventsView(),
              PatrocinadorView(),
            ],
          ),
        ),
      ],
    );
  }
}
