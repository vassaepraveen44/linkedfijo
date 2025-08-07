import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../components/text/text_widget.dart';
import '../../constants/image_constants.dart';
import '../../constants/theme_constants.dart';
import '../../providers/help_profile_provider.dart';
import '../../utils/helpers/twl.dart';

class RatingsAndReviewsPage extends StatefulWidget {
  const RatingsAndReviewsPage({Key? key}) : super(key: key);

  @override
  State<RatingsAndReviewsPage> createState() => _RatingsAndReviewsPageState();
}

class _RatingsAndReviewsPageState extends State<RatingsAndReviewsPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final helpprovider = context.read<HelperProfileProvider>();
      await helpprovider.ViewProviderReviews();
      context
          .read<HelperProfileProvider>()
          .clearVotes(); // <- your reset function
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 9.w, // Adjust width as needed
        leading: GestureDetector(
          onTap: () {
            Twl.navigateBack();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Image.asset(
              ImageConstants.blackarrow,
              height: 2.h,
              fit: BoxFit.contain,
            ),
          ),
        ),
        title: GlobalText(
          text: 'Ratings & Reviews',
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
        centerTitle: false,
      ),
      body: Consumer<HelperProfileProvider>(
        builder: (BuildContext context, value, Widget? child) {
          if (value.isLoading) {
            return Center(
              child: ShimmerLoading(
                height: 100,
              ),
            );
          }
          return Padding(
            padding: EdgeInsets.all(4.w),
            child: ListView(
              children: [
                SizedBox(height: 1.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        GlobalText(
                          // Safely convert to string and provide default value
                          text: (value.ratingProfileList['average_rating']
                                      .toString() ??
                                  '0')
                              .toString(),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                        ),
                        Row(
                          children: List.generate(
                            // Convert string to int or default to 0
                            value.ratingProfileList['average_rating'],
                            (index) {
                              return Padding(
                                padding: EdgeInsets.only(
                                    right: index != 3 ? 8.0 : 0),
                                child: Image.asset(
                                  ImageConstants.star,
                                  width: 4.w,
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(height: 1.h),
                        GlobalText(
                          // Safely handle the total reviews count
                          text:
                              '${value.ratingProfileList['total_reviews']?.toString() ?? '0'} Reviews',
                          fontSize: 8.sp,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Column(
                        children: [
                          buildRatingBar(
                              5,
                              double.parse(value
                                      .ratingProfileList['bar_percentages']['5']
                                      .toString()) /
                                  100),
                          SizedBox(height: 0.5.h),
                          buildRatingBar(
                              4,
                              double.parse(value
                                      .ratingProfileList['bar_percentages']['4']
                                      .toString()) /
                                  100),
                          SizedBox(height: 0.5.h),
                          buildRatingBar(
                              3,
                              double.parse(value
                                      .ratingProfileList['bar_percentages']['3']
                                      .toString()) /
                                  100),
                          SizedBox(height: 0.5.h),
                          buildRatingBar(
                              2,
                              double.parse(value
                                      .ratingProfileList['bar_percentages']['2']
                                      .toString()) /
                                  100),
                          SizedBox(height: 0.5.h),
                          buildRatingBar(
                              1,
                              double.parse(value
                                      .ratingProfileList['bar_percentages']['1']
                                      .toString()) /
                                  100),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                ListView.builder(
                    scrollDirection: Axis.vertical,
                    physics: ScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: value.ratingProfileList['reviews'].length,
                    itemBuilder: (_, i) {
                      final reviewList = value.ratingProfileList['reviews'][i];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ClipOval(
                                child: Image.network(reviewList['user_pic'],
                                    width: 10.w,
                                    height: 10.w,
                                    fit: BoxFit.cover),
                              ),
                              SizedBox(width: 3.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  GlobalText(
                                      text: reviewList['user_name'],
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11.sp),
                                  SizedBox(height: 0.5.h),
                                ],
                              ),
                              const Spacer(),
                              // Image.asset(
                              //   ImageConstants.like,
                              //   width: 4.w,
                              // )
                            ],
                          ),
                          SizedBox(height: 1.h),
                          Row(
                            children: [
                              Row(
                                children: List.generate(
                                  double.tryParse(
                                              reviewList['rating'].toString())
                                          ?.toInt() ??
                                      0,
                                  (index) => Icon(Icons.star,
                                      color: Colors.amber, size: 3.5.w),
                                ),
                              ),
                              SizedBox(
                                width: 2.w,
                              ),
                              GlobalText(
                                  text: reviewList['created_on'],
                                  fontSize: 8.sp,
                                  color: Colors.grey[600]),
                            ],
                          ),
                          SizedBox(height: 0.5.h),
                          GlobalText(
                            text: reviewList['review'],
                            fontSize: 7.5.sp,
                            color: Colors.grey[800],
                            fontWeight: FontWeight.w500,
                          ),
                          SizedBox(height: 1.h),
                          Row(
                            children: [
                              GlobalText(
                                text: 'Did you find this review helpful',
                                fontSize: 7.5.sp,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: () async {
                                  // setState(() {
                                  //   value.isYes = i;
                                  //   print("isYes: ${value.isYes}");
                                  // });

                                  print(
                                      "Review ID: ${reviewList['id'].toString()}");
                                  context
                                          .read<HelperProfileProvider>()
                                          .setReviewId =
                                      reviewList['id'].toString();
                                  context
                                      .read<HelperProfileProvider>()
                                      .setVote(i, "yes");

                                  await value.VoteHelpful(context, "1");
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 3.w, vertical: 0.3.h),
                                  decoration: BoxDecoration(
                                    color: value.selectedVotes[i] == "yes"
                                        ? const Color.fromARGB(
                                            255, 221, 206, 247)
                                        : Colors.white, // Fill background color
                                    border:
                                        Border.all(color: Color(0xFF000000)),
                                    borderRadius: BorderRadius.circular(2.w),
                                  ),
                                  child: GlobalText(
                                    text: 'Yes',
                                    color: Colors
                                        .black, // Make text visible on deepPurple background
                                    fontSize: 9.sp,
                                  ),
                                ),
                              ),
                              SizedBox(width: 3.w),
                              GestureDetector(
                                onTap: () async {
                                  // setState(() {
                                  //   value.isYes = i;
                                  //   print("isYes: ${value.isYes}");
                                  // });
                                  print(
                                      "Review ID: ${value.ratingProfileList['reviews'][i]['id'].toString()}");
                                  context
                                          .read<HelperProfileProvider>()
                                          .setReviewId =
                                      value.ratingProfileList['reviews'][i]
                                              ['id']
                                          .toString();

                                  context
                                      .read<HelperProfileProvider>()
                                      .setVote(i, "no");
                                  await value.VoteHelpful(context, "0");
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 3.w, vertical: 0.3.h),
                                  decoration: BoxDecoration(
                                    color: value.selectedVotes[i] == "no"
                                        ? const Color.fromARGB(
                                            255, 221, 206, 247)
                                        : Colors.white, // Fill background color
                                    border:
                                        Border.all(color: Color(0xFF000000)),
                                    borderRadius: BorderRadius.circular(2.w),
                                  ),
                                  child: GlobalText(
                                      text: 'No',
                                      color: Colors.black,
                                      fontSize: 9.sp),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                        ],
                      );
                    })
              ],
            ),
          );
        },
      ),
    );
  }
}

Widget buildRatingBar(int stars, double percent) {
  return Row(
    children: [
      GlobalText(text: '$stars', fontSize: 10.sp),
      SizedBox(width: 1.w),
      Expanded(
        child: LinearProgressIndicator(
          value: percent,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(ThemeConstants
              .kAppGradient.colors[0]), // Extract color from gradient
          minHeight: 1.2.h,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ],
  );
}

Widget buildReviewTile(
    String name, String date, String content, String imagePath) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          ClipOval(
            child: Image.asset(imagePath,
                width: 10.w, height: 10.w, fit: BoxFit.cover),
          ),
          SizedBox(width: 3.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlobalText(
                  text: name, fontWeight: FontWeight.bold, fontSize: 11.sp),
              SizedBox(height: 0.5.h),
            ],
          ),
          const Spacer(),
          Image.asset(
            ImageConstants.like,
            width: 4.w,
          )
        ],
      ),
      SizedBox(height: 1.h),
      Row(
        children: [
          Row(
            children: List.generate(
              4,
              (index) {
                return Icon(Icons.star, color: Colors.amber, size: 3.5.w);
              },
            ),
          ),
          GlobalText(text: date, fontSize: 8.sp, color: Colors.grey[600]),
        ],
      ),
      SizedBox(height: 0.5.h),
      GlobalText(
        text: content,
        fontSize: 7.5.sp,
        color: Colors.grey[800],
        fontWeight: FontWeight.w500,
      ),
      SizedBox(height: 1.h),
      Row(
        children: [
          GlobalText(
            text: 'Did you find this review helpful',
            fontSize: 7.5.sp,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.3.h),
            decoration: BoxDecoration(
              color: const Color.fromARGB(
                  255, 221, 206, 247), // Fill background color
              border: Border.all(color: Color(0xFF000000)),
              borderRadius: BorderRadius.circular(2.w),
            ),
            child: GlobalText(
              text: 'Yes',
              color: Colors.black, // Make text visible on deepPurple background
              fontSize: 9.sp,
            ),
          ),
          SizedBox(width: 3.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.3.h),
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFF000000)),
              borderRadius: BorderRadius.circular(2.w),
            ),
            child: GlobalText(text: 'No', color: Colors.black, fontSize: 9.sp),
          ),
        ],
      ),
      SizedBox(height: 2.h),
    ],
  );
}
