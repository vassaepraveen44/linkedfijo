import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/text/gradient_text_widget.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:sizer/sizer.dart';

/// A reusable profile header card with avatar, name, role, email, and bookmark icon.
class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({
    Key? key,
    required this.imageUrl,
    required this.name,
    required this.role,
    required this.email,
    this.isBookmarked = false,
    required this.onBookmarkTap,
  }) : super(key: key);

  /// URL or asset path for the avatar image.
  final String imageUrl;

  /// User's full name.
  final String name;

  /// User's role or title.
  final String role;

  /// User's email address.
  final String email;

  /// Whether the card is bookmarked.
  final bool isBookmarked;

  /// Callback when bookmark icon is tapped.
  final VoidCallback onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: const BoxDecoration(
              color: ThemeConstants.whiteBackgroundCLR,
              borderRadius: BorderRadius.all(Radius.circular(10)),
              boxShadow: [ThemeConstants.customBoxShadow],
            ),
            child: Row(
              children: [
                // Avatar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ThemeConstants.bordercolor,
                      width: 1.5,
                    ),
                    boxShadow: const [ThemeConstants.customBoxShadow],
                  ),
                  child: ClipOval(
                    child: Image.network(
                      imageUrl,
                      width: 16.w,
                      height: 16.w,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                // Name, role, email
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GlobalText(
                        text: name,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: ThemeConstants.backgroundColorDark,
                      ),
                      SizedBox(height: 0.5.h),
                      GradientText(
                        text: role,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(height: 0.5.h),
                      GlobalText(
                        text: email,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        color: ThemeConstants.greytext,
                      ),
                    ],
                  ),
                ),
                // Bookmark icon
              ],
            ),
          ),
        ),
        Positioned(
          top: 2.h,
          right: 5.w,
          child: IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              size: 6.w,
              color: ThemeConstants.greytext,
            ),
            onPressed: onBookmarkTap,
          ),
        ),
      ],
    );
  }
}
