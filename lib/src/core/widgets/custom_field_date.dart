import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomFieldDate extends StatelessWidget {
  final String labelText;
  final TextEditingController controller;
  final bool? isRequired;

  const CustomFieldDate({
    super.key,
    required this.labelText,
    required this.controller,
    this.isRequired,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36.h,
      padding: EdgeInsets.only(left: 8.w),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2), width: 1.w),
      ),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        onTap: () async {
          final DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2101),
          );

          if (pickedDate != null) {
            final String formattedDate = DateFormat(
              'yyyy-MM-dd',
            ).format(pickedDate);
            controller.text = formattedDate;
          }
        },
        decoration: InputDecoration(
          labelText: labelText,
          suffixIcon: const Icon(Icons.calendar_today),
          border: InputBorder.none,
        ),
        validator: (value) {
          if (isRequired == true && (value == null || value.isEmpty)) {
            return 'This field is required';
          }
          return null;
        },
      ),
    );
  }
}
