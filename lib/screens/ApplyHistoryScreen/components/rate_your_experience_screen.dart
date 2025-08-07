import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_rating_bar_plus/flutter_rating_bar_plus.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/components/loaders/shimmer_loading.dart';
import 'package:flutter_starter_kit/components/text/text_widget.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/hire_history_provider.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../providers/apply_history_profile.dart';
import '../../../utils/helpers/twl.dart';
import '../../EmployerDetailsScreen/components/employer_custom_feilds.dart';
import '../../WorkExperienceScreen/components/common_textform_feild.dart';

class RateYourExperienceScreen extends StatefulWidget {
  const RateYourExperienceScreen({super.key});

  @override
  State<RateYourExperienceScreen> createState() =>
      _RateYourExperienceScreenState();
}

class _RateYourExperienceScreenState extends State<RateYourExperienceScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // await context.read<HireHistoryProvider>();
      // final hireprov = Provider.of<HireHistoryProvider>(context);
  
    });
  }

  final TextEditingController feedbackController = TextEditingController();
  final GlobalKey<FormState> feedkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeConstants.whiteBackgroundCLR,
      appBar: AppBar(
        backgroundColor: ThemeConstants.whiteBackgroundCLR,
      ),
      body: Consumer<HireHistoryProvider>(
        builder: (BuildContext context, provider, Widget? child) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.3.h, vertical: 3.5.w),
            child: Form(
              key: feedkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: GlobalText(
                      text: "Rate Your Experience",
                      color: ThemeConstants.blackColor,
                    ),
                  ),
                  SizedBox(
                    height: 2.0.h,
                  ),
                  RatingBar.builder(
                    initialRating: 0,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      print('User rated: $rating');
                      provider.setRatingFun = rating.toString();
                      // TODO: Save or submit rating
                    },
                    unratedColor: Colors.grey.shade300,
                  ),
                  SizedBox(
                    height: 3.1.h,
                  ),
                  EmployerCustomFeilds(
                    initialValue: provider.feedback,
                    controller: feedbackController,
                    maxLines: 7,
                    minLines: 5,
                    hintText: "Write Your Feedback",
                    isPassword: false,
                    isSuffixPressed: () {},
                    isObscureText: false,
                    typeOfRed: <TextInputFormatter>[
                      SingleSpaceFormatter(), // Custom formatter to allow only one middle space
                      // FilteringTextInputFormatter.deny(RegExp(r'^\s')),
                      // FilteringTextInputFormatter.allow(
                      //     RegExp(r'[0-9\s]')), // Allow letters,

                      // LengthLimitingTextInputFormatter(10),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter feedback';
                      }
                      return null;
                    },
                    isErrorText: false,
                    isErrorTextString: "Please enter feedback",
                    keyboardPopType: TextInputType.text,
                    icontap: () {},
                    isicon: false,
                    passwordicon: Icons.visibility,
                    lablename: 'Write Your Feedback',
                    isread: true,
                    textCapitalization: TextCapitalization.sentences,
                    onChangeVal: (value) {
                      provider.feedbackFun = value.toString();
                    },
                  ),
                  SizedBox(
                    height: 2.5.h,
                  ),
                  provider.isLoading
                      ? const SmallLoader()
                      : GlobalNormalButton(
                          width: 100.w,
                          text: "Submit",
                          onPressed: () {
                            // provider.SubmitProviderReview();
                            if (feedkey.currentState!.validate()) {
                              if (provider.getRating == 0 ||
                                  provider.getRating.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Please provide a rating')),
                                );
                                return;
                              }
                              provider.SubmitProviderReview(context);
                            }
                          }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
