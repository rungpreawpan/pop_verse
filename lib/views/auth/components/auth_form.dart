import 'package:flutter/material.dart';

class AuthForm extends StatelessWidget {
  final Key? formKey;
  final List<Widget> children;

  const AuthForm({
    super.key,
    this.formKey,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24.0, 32.0, 24.0, 24.0),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }
}