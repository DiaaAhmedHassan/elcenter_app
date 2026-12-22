import 'package:elcenter/core/design_system/app_theme.dart';
import 'package:elcenter/core/design_system/app_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

// ignore: must_be_immutable
class CustomCheckBox extends StatefulWidget {
   CustomCheckBox({super.key, required this.label, this.isChecked = false});


  final String label;
  bool isChecked;



  @override
  State<CustomCheckBox> createState() => _CustomCheckBoxState();
}

class _CustomCheckBoxState extends State<CustomCheckBox> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: widget.isChecked?context.colors.primaryContainer: context.colors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: BoxBorder.all(width: widget.isChecked? 2: 1,
         color: widget.isChecked?context.colors.primary :context.colors.outline)
        ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.label, style: AppTypography.bodyMd,),
          Checkbox(
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            checkColor: Colors.white,
            fillColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.selected)) {
                return context.colors.primary; // Color when checked
              }
              return context.colors.onSurface; // Background when unchecked
            }),
            value: widget.isChecked,
            onChanged: (val) {
              setState(() {
                widget.isChecked = !widget.isChecked;
              });
            },
          ),
        ],
      ),
    );
  }
}
