import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/constants/theme_constants.dart';
import 'package:flutter_starter_kit/providers/quick_services_categories_provider.dart';
import 'package:flutter_starter_kit/providers/service_list_provider.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/appbar.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/components/quick_services_shimmer_card.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/full_services.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/quick_services_list_card.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../QuickServiceSearchScreen/Providers/quick_service_filter_provider.dart';

class QuickServicesList extends StatefulWidget {
  const QuickServicesList({Key? key}) : super(key: key);
  @override
  State<QuickServicesList> createState() => _QuickServicesListState();
}

class _QuickServicesListState extends State<QuickServicesList> {
  @override
  void initState() {
    super.initState();

    // Clear the search field and search results

    final provider = context.read<QuickServicesCategoriesProvider>();
    provider.searchFeildController.clear();
    provider.setTitle(""); // Clear search title
    provider.clearSearchResults(); // You'll define this method

    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.getAllServiceCategories(); // Or however you fetch initial data
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ThemeConstants.transparentAppBar,
      body: Column(
        children: [
          const CommonAppBar(),
          SizedBox(height: 2.h),
          Consumer<QuickServicesCategoriesProvider>(
            builder: (ctx, provider, _) {
              if (provider.getLoading) {
                return const QuickServicesShimmerCard();
              }
              final list = provider.getServiceCategoryList ?? "";
              if (list.isEmpty) {
                return const Center(child: Text('No categories available.'));
              }
              return Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.only(bottom: 20.h, left: 3.w, right: 3.w),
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
                        rating: cat['avg_rating'].toString() ?? '',
                        providers: '${cat['provider_count'] ?? ""} Providers',
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
        child: SizedBox(
          width: double.infinity,
          child: GlobalNormalButton(
            text: 'Back',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }
}
