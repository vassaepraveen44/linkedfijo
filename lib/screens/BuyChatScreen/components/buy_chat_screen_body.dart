import 'package:flutter/material.dart';

import '../../../components/no_internet_widget.dart';

class BuyChatScreenBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InternetConnectionWrapper(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Code for Product Detail screen body
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                SizedBox(height: 20),
                Text('Product Name'),
                SizedBox(height: 10),
                Text('Product Description'),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    // Handle add to cart button press
                  },
                  child: Text('Add to Cart'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
