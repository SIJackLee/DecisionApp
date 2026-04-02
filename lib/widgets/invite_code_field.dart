import 'package:flutter/material.dart';

class InviteCodeField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onSubmitted;

  const InviteCodeField({
    super.key,
    required this.controller,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textCapitalization: TextCapitalization.characters,
      maxLength: 6,
      decoration: const InputDecoration(
        hintText: '예) A7K9Q2',
        counterText: '',
      ),
      onSubmitted: onSubmitted,
    );
  }
}

