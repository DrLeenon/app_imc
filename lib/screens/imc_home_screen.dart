import 'package:app_imc/components/gender.dart';
import 'package:app_imc/components/height.dart';
import 'package:app_imc/components/number_selector.dart';
import 'package:app_imc/core/app_colores.dart';
import 'package:app_imc/core/text_styles.dart';
import 'package:app_imc/screens/imc_result_screen.dart';
import 'package:flutter/material.dart';

class ImcHome extends StatefulWidget {
  const ImcHome({super.key});

  @override
  State<ImcHome> createState() => _ImcHomeState();
}

class _ImcHomeState extends State<ImcHome> {
  int selectedAge = 19;
  int selectedWeight = 60;
  double selectedHeight = 160;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gender(),
        HeightWrap(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 0,
              bottom: 0,
            ),
            child: Row(
              children: [
                Expanded(
                  child: NumberSelector(
                    title: "PESO (Kg)",
                    value: selectedWeight,
                    onDecrement: () {
                      setState(() {
                        selectedWeight--;
                      });
                    },
                    onIncrement: () {
                      setState(() {
                        selectedWeight++;
                      });
                    },
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: NumberSelector(
                    title: "EDAD",
                    value: selectedAge,
                    onDecrement: () {
                      setState(() {
                        selectedAge--;
                      });
                    },
                    onIncrement: () {
                      setState(() {
                        selectedAge++;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            height: 70,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // NUEVA PANTALLA
                    builder: (context) => ImcResultScreen(
                      age: selectedAge,
                      weight: selectedWeight,
                      height: selectedHeight,
                    ),
                  ),
                );
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                backgroundColor: WidgetStatePropertyAll(AppColors.primary),
              ),
              child: Text("CALCULAR", style: TextStyles.bodyText),
            ),
          ),
        ),
      ],
    );
  }

  Height HeightWrap() {
    return Height(
      selectedHeight: selectedHeight,
      onChangedHeight: (newHeight) {
        setState(() {
          selectedHeight = newHeight;
        });
      },
    );
  }
}
