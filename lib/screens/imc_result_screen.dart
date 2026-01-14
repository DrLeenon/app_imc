import 'package:app_imc/core/app_colores.dart';
import 'package:app_imc/core/container_styles.dart';
import 'package:app_imc/core/text_styles.dart';
import 'package:flutter/material.dart';

class ImcResultScreen extends StatelessWidget {
  final int age;
  final int weight;
  final double height;

  const ImcResultScreen({
    super.key,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    double fixedheight = height / 100;
    double imc = weight / (fixedheight * fixedheight);
    return Scaffold(
      appBar: AppBar(
        title: Text("Resultado IMC"),
        foregroundColor: AppColors.fonts,
        backgroundColor: AppColors.backgroundComponent,
      ),
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Container(
          //color: Colors.yellow,
          child: Column(
            children: [
              Container(
                //color: Colors.amber,
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Text("Resultado", style: TextStyles.boldText),
                ),
              ),
              Expanded(
                // CUADRO CONTENIDO CENTRAL
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 16.0,
                    right: 16,
                    bottom: 16,
                    top: 0,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: ContainerStyles.containerBasic,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: getColorByImc(imc), //Método para color
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: Text(
                              imc.toStringAsFixed(1),
                              style: TextStyles.resultStyle,
                            ),
                          ),
                        ),
                        SizedBox(height: 50),
                        Text(getTitleByImc(imc), style: TextStyles.boldText),
                        SizedBox(
                          //color: Colors.yellow,
                          width: 250,
                          child: Text(
                            getdescriptionByImc(imc),
                            style: TextStyles.descriptionText,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              //BOTOON FINALIZAR
              Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 32,
                  top: 16,
                ),
                child: SizedBox(
                  height: 70,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll(
                        AppColors.primary,
                      ),
                    ),
                    child: Text("FINALIZAR", style: TextStyles.bodyText),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color getColorByImc(double imc) {
    return switch (imc) {
      < 18.5 => Colors.blue,
      >= 18.5 && <= 24.5 => Colors.green,
      > 24.5 && < 30 => Colors.yellow,
      > 30 && <= 39 => Colors.orange,
      _ => Colors.red,
    };
  }

  String getTitleByImc(double imc) {
    return switch (imc) {
      < 18.5 => "BAJO PESO",
      >= 18.5 && <= 24.5 => "NORMAL",
      > 24.5 && < 30 => "SOBREPESO",
      > 30 && <= 39 => "OBESIDAD I",
      _ => "OBESIDAD II",
    };
  }

  String getdescriptionByImc(double imc) {
    return switch (imc) {
      < 18.5 => "Tienes un peso inferior al normal. Intenta comer un poco más.",
      >= 18.5 && <= 24.5 => "Tienes un peso normal. ¡Buen trabajo!",
      > 24.5 && < 30 => "Tienes sobrepeso. Intenta hacer más ejercicio.",
      > 30 && <= 39 =>
        "Tienes obesidad. Debes cuidar tu alimentación y hacer ejercicio.",
      _ =>
        "Tienes obesidad severa. Consulta a un médico para mejorar tu salud.",
    };
  }
}
