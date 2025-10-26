import 'package:flutter/material.dart';


/// white rounded card with elevation used for social sign-in buttons
class SocialCardButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final  Color buttoncolor;
  const SocialCardButton({required this.child, required this.onPressed,required this.buttoncolor});

  @override
  Widget build(BuildContext context) {
    // full width - uses parent horizontal padding
    return SizedBox(
      height: 60,

      child: GestureDetector(

        onTap: onPressed,
        child: Card(
          color: buttoncolor,
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [child],
            ),
          ),
        ),
      ),
    );
  }
}