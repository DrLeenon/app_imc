import 'package:app_imc/core/app_colores.dart';
import 'package:app_imc/core/text_styles.dart';
import 'package:flutter/material.dart';

class Gender extends StatefulWidget {
  const Gender({super.key});

  @override
  State<Gender> createState() => _GenderState();
}

class _GenderState extends State<Gender> {
  String? genderSelector;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //HOMBREEEEEEE
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                genderSelector = "Hombre";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                left: 16,
                top: 18,
                bottom: 16,
                right: 8,
              ),
              child: Container(
                //HOMBRE
                decoration: BoxDecoration(
                  color:
                      genderSelector ==
                          "Hombre" // if para cambio de color
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Column(
                    //HOMBRE
                    children: [
                      Icon(Icons.male, size: 130),
                      Text("Male", style: TextStyles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        //MUJEEEEEER
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                genderSelector = "Mujer";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                left: 8,
                top: 18,
                bottom: 16,
                right: 16,
              ),
              child: Container(
                //MUJER
                decoration: BoxDecoration(
                  color: genderSelector == "Mujer"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Column(
                    //Mujer
                    children: [
                      Icon(Icons.female, size: 130),
                      Text("Female", style: TextStyles.bodyText),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
