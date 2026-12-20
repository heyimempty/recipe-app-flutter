import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NutritionInfo extends StatelessWidget {
  final BuildContext context;
  final String value;
  final String unit;
  final String svgPath;

  const NutritionInfo(this.context, this.value, this.unit, this.svgPath,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          svgPath,
          height: 30,
          width: 30,
        ),
        if (unit == 'Kcal')
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium,
          )
        else
          RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.titleMedium,
              children: <TextSpan>[
                TextSpan(text: value),
                const TextSpan(
                    text: ' g',
                    style: TextStyle(fontWeight: FontWeight.normal)),
              ],
            ),
          ),
        Text(
          unit,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
