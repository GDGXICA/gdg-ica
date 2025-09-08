import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:gdg_ica/core/widgets/about_section.dart';
import 'package:gdg_ica/features/memories/presentation/views/memories_view.dart';

class MemoriesScreen extends StatefulWidget {
  const MemoriesScreen({super.key});

  @override
  State<MemoriesScreen> createState() => _MemoriesScreenState();
}

class _MemoriesScreenState extends State<MemoriesScreen>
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

    return DefaultTabController(
      length: 4,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(
            child: AboutSection(
              title: 'Nuestros Memories',
              description:
                  '¿Recuerdas esos grandes momentos? Vuelve a vivir la experiencia de nuestros eventos memorables, como los DevFests, Study Jams y el I/O Extended. ¡Pronto más novedades!',
              colors: [Color(0xff005EFF), Color(0xffEFBC58)],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: ButtonsTabBar(
                controller: _tabController,
                backgroundColor: Color(0xffEF4444),
                unselectedBackgroundColor: isDarkTheme == Brightness.light
                    ? Color(0xffF5F5F5)
                    : Color(0xff303030),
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
                radius: 20,
                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                tabs: const [
                  Tab(text: 'Todos los recuerdos'),
                  Tab(text: '2025'),
                  Tab(text: '2024'),
                  Tab(text: '2023'),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            AllMemoriesView(tabController: _tabController),
            TwentyFiveView(),
            TwentyFourView(),
            TwentyThreeView(),
          ],
        ),
      ),
    );
  }
}
