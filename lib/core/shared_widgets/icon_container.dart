
import 'package:elcenter/core/shared_widgets/directed_icon.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class IconContainer extends StatelessWidget {
  const IconContainer({
    super.key,
    
    this.backgrondColor = const Color(0xff1E3A6E),
    this.iconColor = const Color(0xff80ABFF), 
    required this.icon, this.border, 
    this.padding = 14,
    this.onTap
  });


  final CustomData icon;
  final Color backgrondColor;
  final Color iconColor;
  final BoxBorder? border;
  final double padding;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(padding.r),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: backgrondColor,
          border: border
        ),
        child: DirectedIcon(icon: icon, iconColor: iconColor,),
      ),
    );
  }
}
