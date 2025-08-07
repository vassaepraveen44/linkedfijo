import 'package:flutter/material.dart';
import 'package:flutter_starter_kit/screens/QuickServicesScreen/components/service_card.dart';

class QuickServiceScreenBody extends StatelessWidget {
  const QuickServiceScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          ServicesList(),
        ],
      ),
    );
  }
}
