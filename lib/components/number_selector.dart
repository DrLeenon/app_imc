import 'package:app_imc/core/app_colores.dart';
import 'package:app_imc/core/container_styles.dart';
import 'package:app_imc/core/text_styles.dart';
import 'package:flutter/material.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int value;
  final Function() onIncrement;
  final Function() onDecrement;

  const NumberSelector({
    super.key,
    required this.title,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ContainerStyles.containerBasic, //Estilo del cuadro
      child: Padding(
        padding: const EdgeInsets.only(
          left: 18,
          right: 18,
          top: 22,
          bottom: 22,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.title, style: TextStyles.bodyText),
            Text(widget.value.toString(), style: TextStyles.boldText),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center, //centrar botones
              children: [
                botonMenos(),
                SizedBox(width: 16), //Espaciado entre botones
                botonMas(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  FloatingActionButton botonMas() {
    return FloatingActionButton(
      heroTag: null,
      onPressed: () {
        setState(() {
          widget.onIncrement();
        });
      },
      shape: CircleBorder(),
      backgroundColor: AppColors.primary,
      child: Icon(Icons.add, color: AppColors.fonts, size: 25),
    );
  }

  FloatingActionButton botonMenos() {
    return FloatingActionButton(
      heroTag: null,
      onPressed: () {
        setState(() {
          widget.onDecrement();
        });
      },
      shape: CircleBorder(),
      backgroundColor: AppColors.primary,
      child: Icon(Icons.remove, color: AppColors.fonts, size: 25),
    );
  }
}
