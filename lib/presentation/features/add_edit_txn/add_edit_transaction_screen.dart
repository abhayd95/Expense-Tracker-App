import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class AddEditTransactionScreen extends StatelessWidget {
  final String? transactionId;

  const AddEditTransactionScreen({
    super.key,
    this.transactionId,
  });

  @override
  Widget build(BuildContext context) {
    final isEditing = transactionId != null;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Transaction' : AppStrings.addTransaction),
      ),
      body: Center(
        child: Text(
          '${isEditing ? 'Edit' : 'Add'} Transaction Screen - Coming Soon',
        ),
      ),
    );
  }
}