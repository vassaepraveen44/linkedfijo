import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../components/buttons/global_button2.dart';

class HomeFixes extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback onPressed;

  const HomeFixes({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 4.w),
      child: SizedBox(
        width: 32.w,
        height: 22.h, // Make sure there's enough height
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(100),
                    topRight: Radius.circular(100),
                  ),
                  child: Image.network(
                    imagePath,
                    width: 32.w,
                    height: 18.h, // Enough room for image
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              child: GlobalNormalButton(
                text: title,
                onPressed: onPressed,
                width: 28.w,
                height: 4.5.h,
                borderRadius: 30,
                fontSize: 9.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Quicksand',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
