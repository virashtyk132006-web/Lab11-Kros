import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/corner_provider.dart';

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final corners = Provider.of<CornerProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _sliderRow(
                  label: "TL",
                  value: corners.topLeft,
                  onChange: corners.setTopLeft,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _sliderRow(
                  label: "TR",
                  value: corners.topRight,
                  onChange: corners.setTopRight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _sliderRow(
                  label: "BL",
                  value: corners.bottomLeft,
                  onChange: corners.setBottomLeft,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _sliderRow(
                  label: "BR",
                  value: corners.bottomRight,
                  onChange: corners.setBottomRight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sliderRow({
    required String label,
    required double value,
    required Function(double) onChange,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$label: ${value.toStringAsFixed(2)}"),
        Slider(
          value: value,
          max: 150,
          onChanged: onChange,
        ),
      ],
    );
  }
}
