// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class DefTextFormField extends StatelessWidget {
  String hinttext;
  void Function(String)? onChanged;
  TextEditingController? controller;
  String? prefiexiconname;
  String? Function(String?)? validator;
  IconButton? suffixIcon;
  bool? obscureText;
  int? maxLines;

  DefTextFormField({
    super.key,
    required this.hinttext,
    this.onChanged,
    this.maxLines,
    this.controller,
    this.prefiexiconname,
    this.suffixIcon,
    this.obscureText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      maxLines: maxLines ?? 1,
      obscureText: obscureText ?? false,
      validator: validator,
      decoration: InputDecoration(
        hintText: hinttext,
        suffixIcon: suffixIcon,

        prefixIcon: prefiexiconname == null
            ? null
            : SvgPicture.asset(
                'assets/icons/$prefiexiconname.svg',
                width: 24,
                height: 24,
                fit: BoxFit.scaleDown,
              ),
      ),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
    );
  }
}
