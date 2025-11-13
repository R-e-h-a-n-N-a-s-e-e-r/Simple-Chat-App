import 'package:flutter/material.dart';

class InputButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final Color buttonColor;
  final Color textColor;
  final bool isLoading;
  final double height;
  final double borderRadius;
  final Widget? child; // Optional: To use a custom child instead of text

  const InputButton({
    super.key,
    required this.onPressed,
    this.title = 'Button', // Default title if not provided
    this.buttonColor = Colors.blue, // Default button color
    this.textColor = Colors.white, // Default text color
    this.isLoading = false,
    this.height = 50.0,
    this.borderRadius = 8.0,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      // Makes the button take the full width of its parent
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed, // Disable button when loading
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          // Disables the splash effect when the button is in a loading state
          splashFactory: isLoading ? NoSplash.splashFactory : null,
        ),
        child: isLoading
            ? const SizedBox(
          height: 25,
          width: 25,
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 3.0,
          ),
        )
            : child ?? // Use the custom child if provided, otherwise use the title
            Text(
              title,
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
      ),
    );
  }
}
