import 'package:flutter/material.dart';
import 'package:gdg_ica/features/memories/presentation/widgets/memories_widget.dart';

class TwentyThreeView extends StatelessWidget {
  const TwentyThreeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.only(top: 10, bottom: 10, left: 15),
      child: Column(
        spacing: 20,
        children: [
          SectionMemory(
            name: 'DevFest Ica 2023',
            images: [
              'assets/images/2024_1.png',
              'assets/images/2024_2.png',
              'assets/images/2024_3.png',
            ],
            isMoreActivate: false,
            onTap: () {},
          ),
          SectionMemory(
            name: 'International Women’s Days 2023',
            images: [
              'assets/images/2024_4.png',
              'assets/images/2024_5.png',
              'assets/images/2024_3.png',
            ],
            isMoreActivate: false,

            onTap: () {},
          ),
          SectionMemory(
            name: 'DevFest 2023',
            images: [
              'assets/images/2024_1.png',
              'assets/images/2024_2.png',
              'assets/images/2024_3.png',
            ],
            isMoreActivate: false,

            onTap: () {},
          ),
        ],
      ),
    );
  }
}
