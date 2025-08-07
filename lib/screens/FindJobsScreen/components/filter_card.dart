import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class FilterCardWidget extends StatelessWidget {
  final String filterName;
  const FilterCardWidget({super.key, required this.filterName});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 2.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: ThemeConstants.filterBorder)),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 0.2.h),
                child: GlobalText(
                  text: filterName,
                  style: GoogleFonts.inter(
                      fontSize: 8.sp, color: ThemeConstants.filterText),
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                width: 2.w,
              ),
              InkWell(
                  onTap: () {},
                  child: const Icon(
                    Icons.arrow_drop_down,
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
