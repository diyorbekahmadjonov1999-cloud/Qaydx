import 'package:flutter/material.dart';
import '../models/account_model.dart';

class AccountCard extends StatelessWidget {
  final AccountModel account;
  final bool passwordVisible;

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onPasswordToggle;

  final void Function(String text, String title) onCopy;

  const AccountCard({
    super.key,
    required this.account,
    required this.passwordVisible,
    required this.onEdit,
    required this.onDelete,
    required this.onPasswordToggle,
    required this.onCopy,
  });

  @override
  Widget build(BuildContext context) {
    return Card();
  }
}
