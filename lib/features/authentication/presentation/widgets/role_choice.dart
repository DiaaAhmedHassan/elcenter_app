import 'package:elcenter/core/constants/app_assets.dart';
import 'package:elcenter/core/routing/route_names.dart';
import 'package:elcenter/core/shared_widgets/app_button.dart';
import 'package:elcenter/core/shared_widgets/directed_icon.dart';
import 'package:elcenter/features/authentication/presentation/widgets/selection_option_card.dart';
import 'package:elcenter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';


enum UserRole {teacher, student}

class RoleChoice extends StatefulWidget {
  const RoleChoice({super.key});

  @override
  State<RoleChoice> createState() => _RoleChoiceState();
}

class _RoleChoiceState extends State<RoleChoice> {

  UserRole selectedRole = UserRole.student;

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          SelectionOptionCard(
            icon: AssetValue(AppIcons.teacherIcon),
            title: local.teacher,
            subtitle: local.teacherSelectionSubtitle,
            isSelected: selectedRole == UserRole.teacher,
             onTap: (){
              setState(() {
                selectedRole = UserRole.teacher;
              });
            }
          ),
          SizedBox(height: 12.h,),
          SelectionOptionCard(
            icon: IconValue(Icons.school),
            title: local.student,
            subtitle: local.studentSelectionSubTitle,
            isSelected: selectedRole == UserRole.student,
            onTap: (){
              setState(() {
                selectedRole = UserRole.student;
              });
            },
          ),
      
          SizedBox(height: 80.h,),
          AppButton(
            suffixIcon: Icons.arrow_forward,
            label: "${local.contenueAs}${selectedRole == UserRole.student?local.student: local.teacher}", 
            
            onPressed: (){
              Navigator.pushNamed(context, RouteNames.signup, arguments: selectedRole == UserRole.student);
            })
        ],
      ),
    );
  }
}
