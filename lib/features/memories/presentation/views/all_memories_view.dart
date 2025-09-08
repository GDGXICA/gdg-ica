import 'package:flutter/material.dart';
import 'package:gdg_ica/features/memories/presentation/widgets/memories_widget.dart';

class AllMemoriesView extends StatelessWidget {
  final TabController tabController;

  const AllMemoriesView({super.key, required this.tabController});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.only(top: 10, bottom: 10, left: 15),
      child: Column(
        spacing: 20,
        children: [
          SectionMemory(
            name: 'Recuerdos 2025',
            images: [
              'assets/images/2024_1.png',
              'assets/images/2024_2.png',
              'assets/images/2024_3.png',
            ],
            onTap: () => tabController.animateTo(1),
          ),
          SectionMemory(
            name: 'Recuerdos 2024',
            images: [
              'assets/images/2024_4.png',
              'assets/images/2024_5.png',
              'assets/images/2024_3.png',
            ],
            onTap: () => tabController.animateTo(2),
          ),
          SectionMemory(
            name: 'Recuerdos 2023',
            images: [
              'assets/images/2024_1.png',
              'assets/images/2024_2.png',
              'assets/images/2024_3.png',
            ],
            onTap: () => tabController.animateTo(3),
          ),
        ],
      ),
    );
  }
}


