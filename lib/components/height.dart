import 'package:app_imc/core/app_colores.dart';
import 'package:app_imc/core/container_styles.dart';
import 'package:app_imc/core/text_styles.dart';
import 'package:flutter/material.dart';

class Height extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onChangedHeight;
  const Height({
    super.key,
    required this.selectedHeight,
    required this.onChangedHeight,
  });

  @override
  State<Height> createState() => _HeightState();
}

class _HeightState extends State<Height> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 0, bottom: 16),
      child: Container(
        decoration: ContainerStyles.containerBasic,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Text("Altura", style: TextStyles.bodyText),
              Text(
                "${widget.selectedHeight.toStringAsFixed(0)} cm",
                style: TextStyles.boldText,
              ),
              Slider(
                value: widget.selectedHeight,
                onChanged: (newHeight) {
                  setState(() {
                    widget.onChangedHeight(newHeight);
                  });
                },
                min: 140,
                max: 220,
                divisions: 80,
                label: "${widget.selectedHeight.toStringAsFixed(0)} cm",
                activeColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
