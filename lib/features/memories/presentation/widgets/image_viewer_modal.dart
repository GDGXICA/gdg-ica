import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gdg_ica/features/memories/presentation/widgets/button_nav_white.dart';

class ImageViewerModal extends StatefulWidget {
  final List<String> imageList;
  final int initialIndex;
  final String title;

  const ImageViewerModal({
    super.key,
    required this.imageList,
    required this.initialIndex,
    required this.title,
  });

  @override
  State<ImageViewerModal> createState() => _ImageViewerModalState();
}

class _ImageViewerModalState extends State<ImageViewerModal> {
  late int currentIndex;
  final TransformationController transformationController =
      TransformationController();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  void _resetZoom() {
    transformationController.value = Matrix4.identity();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;

    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(color: Colors.black.withAlpha(0)),
        ),
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 320,
              height: 500,
              decoration: BoxDecoration(
                color: isDarkTheme == Brightness.dark
                    ? Color(0xff323232)
                    : Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const FaIcon(FontAwesomeIcons.circleXmark),
                        ),
                      ],
                    ),
                  ),

                  // Imagen con zoom
                  Expanded(
                    child: InteractiveViewer(
                      transformationController: transformationController,
                      panEnabled: true,
                      scaleEnabled: true,
                      minScale: 1.0,
                      maxScale: 4.0,
                      child: ClipRRect(
                        child: Image.asset(
                          widget.imageList[currentIndex],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Flecha izquierda
        if (currentIndex > 0)
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 50),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (currentIndex > 0) {
                      currentIndex--;
                      _resetZoom();
                    }
                  });
                },
                child: const ButtonNavWhite(isLeft: true),
              ),
            ),
          ),

        // Flecha derecha
        if (currentIndex < widget.imageList.length - 1)
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 50),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (currentIndex < widget.imageList.length - 1) {
                      currentIndex++;
                      _resetZoom();
                    }
                  });
                },
                child: const ButtonNavWhite(isLeft: false),
              ),
            ),
          ),
      ],
    );
  }
}
