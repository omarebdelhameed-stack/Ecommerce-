import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

import '../resource/color_app_ecommerce.dart';

class DescriptionReadMore extends StatelessWidget {
  final String text;

  const DescriptionReadMore(
      this.text, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return ReadMoreText(
      text,
      trimLines: 3,
      trimMode: TrimMode.Line,
      trimCollapsedText: 'Read more',
      trimExpandedText: 'Read less',
      moreStyle: TextStyle(
        color: ColorAppEcommerce.darkBlueColor,
        fontWeight: FontWeight.bold,
      ),
      lessStyle: TextStyle(
        color: ColorAppEcommerce.darkBlueColor,
        fontWeight: FontWeight.bold,
      ),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: ColorAppEcommerce.darkBlueColor,
      ),
    );
  }
}