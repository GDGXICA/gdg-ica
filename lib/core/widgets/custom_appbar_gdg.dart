import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gdg_ica/core/constants/app_images.dart';
import 'package:gdg_ica/core/theme/theme_bloc/theme_bloc.dart';

class CustomAppbarGdg extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbarGdg({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        spacing: 5,
        children: [
          Image.asset(AppImages.logoGDG, height: 60),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                textAlign: TextAlign.center,
                'GDG ICA',
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              Transform.translate(
                offset: Offset(0, -5),
                child: Text(
                  'Google Developer Group Ica',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        InkWell(
          onTap: () {
            context.read<ThemeBloc>().changeTheme();
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.wb_sunny_outlined
                  : Icons.dark_mode_outlined,
              size: 24,
            ),
          ),
        ),
        InkWell(
          onTap: () {
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Badge.count(
              count: 99,
              child: const Icon(Icons.notifications),
            ),
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
