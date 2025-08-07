import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

class CustomCheckTile extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;

  const CustomCheckTile({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Row(
        // mainAxisSize: MainAxisSize.min,
        children: [
          GlobalText(
            text: label,
            fontSize: 9.sp,
            color: ThemeConstants.blackColor,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(width: 4),
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              border: Border.all(color: ThemeConstants.greytext, width: 1),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Checkbox(
              checkColor: ThemeConstants.primary,
              activeColor: ThemeConstants.whiteBackgroundCLR,
              value: value,
              onChanged: onChanged,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2)),
              side: const BorderSide(
                  color: Colors.transparent), // removes double border
              visualDensity: VisualDensity.compact, // reduces padding
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
    );
  }
}
