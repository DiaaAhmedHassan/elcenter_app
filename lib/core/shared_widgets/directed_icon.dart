import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';


class DirectedIcon extends StatelessWidget {
  const DirectedIcon({super.key, required this.icon, this.iconColor= const Color(0xff80ABFF), this.size});

  final CustomData icon;
  final Color iconColor;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return switch(icon){
      IconValue(icon: final icon) => Icon(icon, size: size, color: iconColor,),
      AssetValue(asset: final asset) => SvgPicture.asset(
        asset,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      )
    };
  }
}


sealed class CustomData{
  const CustomData();
}

class IconValue extends CustomData{
  final IconData icon;

  IconValue(this.icon);
}

class AssetValue extends CustomData{
  final String asset;
  AssetValue(this.asset);
}


