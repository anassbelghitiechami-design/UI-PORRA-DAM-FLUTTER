import 'package:flutter/material.dart';

class MarcadorSelector extends StatelessWidget {
  const MarcadorSelector({
    super.key,
    required this.valor,
    required this.onChanged,
  });

  final int valor;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          onPressed: valor > 0 ? () => onChanged(valor - 1) : null,
        ),
        Text('$valor'),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () => onChanged(valor + 1),
        ),
      ],
    );
  }
}
