import 'package:flutter/material.dart';

class NodataView extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Aucune données pour le lieu sélectionné"),
    );
  }

}