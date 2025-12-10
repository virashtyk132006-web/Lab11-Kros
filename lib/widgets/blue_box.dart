import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/corner_provider.dart';

class BlueBox extends StatelessWidget {
  const BlueBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CornerProvider>(
      builder: (context, corners, child) {
        return Container(
          height: 150,
          width: 150,
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(corners.topLeft),
              topRight: Radius.circular(corners.topRight),
              bottomLeft: Radius.circular(corners.bottomLeft),
              bottomRight: Radius.circular(corners.bottomRight),
            ),
          ),
        );
      },
    );
  }
}
