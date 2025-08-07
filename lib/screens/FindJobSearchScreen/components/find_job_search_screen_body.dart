import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../components/forms/global_search_filed.dart';
import '../../../constants/image_constants.dart';
import '../../../providers/quick_services_categories_provider.dart';
import '../../../providers/service_list_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../FindJobsScreen/components/job_lists_card.dart';
import '../../JobViewScreen/job_view_screen.dart';
import '../../QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';
import '../../ServicesScreen/components/quick_services_shimmer_card.dart';
import '../../ServicesScreen/full_services.dart';
import '../../ServicesScreen/quick_services_list.dart';
import '../../ServicesScreen/quick_services_list_card.dart';
import 'find_job_filter_Component.dart';

class FindJobSearchScreenBody extends StatefulWidget {
  @override
  State<FindJobSearchScreenBody> createState() =>
      _FindJobSearchScreenBodyState();
}

class _FindJobSearchScreenBodyState extends State<FindJobSearchScreenBody> {
  TextEditingController searchFeildController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuickServicesCategoriesProvider>().getAllServiceCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.5.w, vertical: 2.6.h),
        child: Column(
          children: [
            TextFormField(
              controller:
                  searchFeildController, // Replace with your actual controller
              autofocus: false,
              readOnly: true, // or true if needed
              onTap: () {
                // Optional search tap callback
                Twl.navigateToScreenAnimated(const QuickServicesList(),
                    context: context);
              },

              onChanged: (value) {
                // Handle changes
              },
              onFieldSubmitted: (value) {
                // Handle submission
              },
              validator: (value) {
                // Your validation logic
                return null;
              },
              autovalidateMode: AutovalidateMode.onUserInteraction,
              style: GoogleFonts.inter(
                fontSize: 16.0,
                color: Colors.black87,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                hintText: 'Search Services..',
                hintStyle: GoogleFonts.inter(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
                filled: true,
                fillColor: Colors.white,
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFE0E0E0)),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red, width: 1.5),
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
            ),
            SizedBox(height: 2.h),
            // ListView.builder(
            //     shrinkWrap: true,
            //     scrollDirection: Axis.vertical,
            //     itemCount: 5,
            //     padding: EdgeInsets
            //         .zero, // Remove any default padding of the ListView
            //     physics: const ClampingScrollPhysics(),
            //     itemBuilder: (_, index) {
            //       return GestureDetector(
            //         onTap: () {
            //           Twl.navigateToScreenAnimated(const JobViewScreen(),
            //               context: context);
            //         },
            //         child: JobListsCard(
            //           avatarHeight: 5.5.h,
            //           avatarLeft: 3.w,
            //           avatarTop: 0.8.h,
            //           avatarWidth: 12.w,
            //           imageUrl: ImageConstants.techweblabs,
            //           title: 'UI/UX Designer',
            //           subtitle: 'techWeblabs',
            //           location: 'Madhapur,Hyderabad',
            //           amountRate: '₹ 20,000 - ₹ 40,000',
            //           bookmarkTap: () {},
            //           workDescription: 'Work from Home',
            //           worktypeDescription: 'Full Time',
            //           workExperienceDescription: 'min.exp 1-2 years',
            //           viewStatus: 'Viewed',
            //           postStatus: ' urgently hiring',
            //           postDetailsView: '2 days ago',
            //         ),
            //       );
            //     }),

//quick service categories
            Consumer<QuickServicesCategoriesProvider>(
              builder: (ctx, provider, _) {
                if (provider.getLoading) {
                  return const QuickServicesShimmerCard();
                }
                final list = provider.getServiceCategoryList ?? "";
                if (list.isEmpty) {
                  return const Center(child: Text('No categories available.'));
                }
                return SizedBox(
                  height: 300,
                  child: GridView.builder(
                    padding:
                        EdgeInsets.only(bottom: 20.h, left: 3.w, right: 3.w),
                    itemCount: list.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 2.w,
                      mainAxisSpacing: 2.w,
                      childAspectRatio: 1.6,
                    ),
                    itemBuilder: (_, i) {
                      final cat = list[i];
                      return GestureDetector(
                        onTap: () {
                          context.read<ServiceListProvider>().setServiceIdFun =
                              cat['id'].toString();
                          context.read<FilterProvider>().skillIdFun =
                              cat['id'].toString();

                          Twl.navigateToScreenAnimated(
                            const ServiceListScreen(),
                            context: context,
                          );
                        },
                        child: QuickServicesListCard(
                          imageUrl: cat['icon'] ?? '',
                          title: cat['name'] ?? '',
                          rating: '4.2',
                          providers: '${cat['providerCount'] ?? 0} Providers',
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
