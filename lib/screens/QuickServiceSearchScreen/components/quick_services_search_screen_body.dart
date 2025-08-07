import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/constants/image_constants.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../components/forms/global_search_filed.dart';
import '../../../providers/all_skill_provider.dart';
import '../../../utils/helpers/twl.dart';
import '../../ServicesScreen/full_services.dart';
import '../../ServicesScreen/quick_services_list_card.dart';
import 'filter_search_Component.dart';

class QuickServicesSearchScreenBody extends StatelessWidget {
  const QuickServicesSearchScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 3.2.w, vertical: 2.1.h),
      child: Column(children: [
        GlobalSearchField2(
          isReadOnly: false,
          filterTap: () {
            // context.read<AllSkillProvider>().serviceIdFun =
            //                     service["id"].toString();
            context.read<AllSkillProvider>().skillLoadFun = true;
            Future.delayed(Duration.zero, () async {
              await context
                  .read<AllSkillProvider>()
                  .GetSkillsByServiceCategory();
            });
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => FilterQuickServiceComponent(
                onClose: () => Navigator.pop(context),
              ),
            );
          },
        ),
        SizedBox(
          height: 3.1.h,
        ),
        SizedBox(
          height: Get.height,
          child: GridView.builder(
            itemCount: 5,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 2.w,
              mainAxisSpacing: 2.w,
              childAspectRatio: 1.6,
            ),
            itemBuilder: (_, i) {
              return GestureDetector(
                onTap: () => Twl.navigateToScreenAnimated(
                  const ServiceListScreen(),
                  context: context,
                ),
                child: const QuickServicesListCard(
                  imageUrl: ImageConstants.dataentry,
                  title: 'Electrian',
                  rating: '4.2',
                  providers: '450',
                ),
              );
            },
          ),
        ),
      ]),
    ) // Code for Product Detail screen body

        );
  }
}
