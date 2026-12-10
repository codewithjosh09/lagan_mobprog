import 'package:lagan_mobprog/constant.dart';
import 'package:lagan_mobprog/widget/custom_text/custom_text.dart';
import 'package:material_ui/material_ui.dart';

class CustomInkwellButton extends StatelessWidget {
  const CustomInkwellButton({
    super.key,
    required this.onTap,
    required this.height,
    required this.width,
    this.buttonName = "",
    this.bgColor = fbDarkPrimary,
    this.fontSize = 1,
    this.icon = const Icon(null),
    this.fontWeight = FontWeight.normal,
    this.fontColor = Colors.white,
  });

  final Function() onTap;
  final double height;
  final double width;
  final double fontSize;
  final Icon icon;
  final FontWeight fontWeight;
  final Color bgColor;
  final Color fontColor;
  final String? buttonName;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: bgColor,
      elevation: 5,
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        splashColor: fbSecondary,
        child: Container(
          height: height,
          width: width,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Center(
            child: buttonName!.isEmpty
                ? icon
                : CustomText(
                    text: buttonName ?? "",
                    fontSize: fontSize,
                    color: fontColor,
                  ),
          ),
        ),
      ),
    );
  }
}
