import 'package:elcenter/features/authentication/presentation/widgets/auth_input.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class HorizontalInputs extends StatelessWidget {
  const HorizontalInputs({super.key, required this.children});

  final List<AuthInput> children;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.w,
      children:List.generate(children.length,
       (index){
        return Expanded(child: children[index],);
       })
    );
  }
}