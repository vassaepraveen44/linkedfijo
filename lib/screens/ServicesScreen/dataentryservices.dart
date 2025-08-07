import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/components/buttons/global_button2.dart';
import 'package:flutter_starter_kit/providers/quick_services_categories_provider.dart';
import 'package:flutter_starter_kit/screens/QuickServicesHomeScreen/components/appbar.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/full_services.dart';
import 'package:flutter_starter_kit/screens/ServicesScreen/quick_services_list_card.dart';
import 'package:flutter_starter_kit/utils/helpers/twl.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class QuickServicesGrid extends StatefulWidget {
  const QuickServicesGrid({Key? key}) : super(key: key);
  @override
  State<QuickServicesGrid> createState() => _QuickServicesGridState();
}

class _QuickServicesGridState extends State<QuickServicesGrid> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<QuickServicesCategoriesProvider>()
          .getAllServiceCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(toolbarHeight: 0, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CommonAppBar(),
            SizedBox(height: 2.h),
            Consumer<QuickServicesCategoriesProvider>(
              builder: (ctx, provider, _) {
                if (provider.getLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = provider.getServiceCategoryList ?? "";
                if (list.isEmpty) {
                  return const Center(child: Text('No categories available.'));
                }
                return Padding(
                  padding: EdgeInsets.all(2.w),
                  child: SizedBox(
                    height: Get.height,
                    child: GridView.builder(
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
                          onTap: () => Twl.navigateToScreenAnimated(
                            const ServiceListScreen(),
                            context: context,
                          ),
                          child: QuickServicesListCard(
                            imageUrl: cat['icon'] ?? '',
                            title: cat['name'] ?? '',
                            rating: '4.2',
                            providers: '${cat['providerCount'] ?? 0} Providers',
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
            SizedBox(
              height: 20.h,
            ) // Back button at bottom
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.h),
        child: SizedBox(
          width: double.infinity,
          child: GlobalNormalButton(
            text: 'BACK',
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }
}
