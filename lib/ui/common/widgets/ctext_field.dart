import 'package:flutter/material.dart';

class CTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final FocusNode? focusNode;
  final bool isObscure;
  final String? Function(String?)? validator;

  const CTextField({
    Key? key,
    this.hintText = "Search..",
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.isObscure = false,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      focusNode: focusNode,
      controller: controller,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      obscureText: isObscure,
      decoration: InputDecoration(
        fillColor: Colors.grey[100],
        filled: true,
        labelText: hintText,
        hintStyle: TextStyle(
          color: Colors.grey[500],
          fontSize: 16,
        ),
        prefixIcon: Icon(
          Icons.search,
          color: Colors.grey[500],
          size: 24,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),
      ),
      style: const TextStyle(
        fontSize: 16,
        color: Colors.black87,
      ),
    );
  }
}
