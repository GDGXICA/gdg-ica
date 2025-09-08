import 'package:flutter/material.dart';
import 'package:gdg_ica/features/memories/presentation/widgets/image_viewer_modal.dart';

class SectionMemory extends StatelessWidget {
  final String name;
  final List<String> images;
  final bool isMoreActivate;
  final Function() onTap;

  const SectionMemory({
    super.key,
    required this.name,
    required this.images,
    required this.onTap,
    this.isMoreActivate = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                (isMoreActivate)
                    ? GestureDetector(
                        onTap: onTap,
                        child: Text(
                          'Ver más',
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xff005EFF),
                          ),
                        ),
                      )
                    : SizedBox(),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: images.length,
              itemBuilder: (context, index) {
                final image = images[index];
                return GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierColor: Colors.grey.withAlpha(130),
                      builder: (context) => ImageViewerModal(
                        imageList: images,
                        initialIndex: index,
                        title: name,
                      ),
                    );
                  },
                  child: Container(
                    width: 215,
                    margin: EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage(image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}