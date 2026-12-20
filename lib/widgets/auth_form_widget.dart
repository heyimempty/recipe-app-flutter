import 'package:flutter/material.dart';
import 'input_field_widget.dart';
import 'primary_button_widget.dart';

class AuthForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final TextEditingController? firstNameController;
  final TextEditingController? lastNameController;
  final TextEditingController? confirmPasswordController;
  final String submitButtonText;
  final VoidCallback onSubmit;
  final String? errorMessage;
  final Color? buttonColor;
  final Color? textColor;
  final double? fontSize;
  final double? width;
  final double? height;

  const AuthForm({
    super.key,
    required this.formKey,
    required this.usernameController,
    required this.passwordController,
    this.firstNameController,
    this.lastNameController,
    this.confirmPasswordController,
    required this.submitButtonText,
    required this.onSubmit,
    this.errorMessage,
    this.buttonColor,
    this.textColor,
    this.fontSize,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (firstNameController != null) ...[
            InputField(
              controller: firstNameController!,
              labelText: 'First Name',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your first name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
          ],
          if (lastNameController != null) ...[
            InputField(
              controller: lastNameController!,
              labelText: 'Last Name',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your last name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
          ],
          InputField(
            controller: usernameController,
            labelText: 'Username',
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your username';
              }
              return null;
            },
          ),
          const SizedBox(height: 10),
          InputField(
            controller: passwordController,
            labelText: 'Password',
            obscureText: true,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              return null;
            },
          ),
          if (confirmPasswordController != null) ...[
            const SizedBox(height: 10),
            InputField(
              controller: confirmPasswordController!,
              labelText: 'Confirm Password',
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please confirm your password';
                }
                if (value != passwordController.text) {
                  return 'Passwords do not match';
                }
                return null;
              },
            ),
          ],
          const SizedBox(height: 20),
          if (errorMessage != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          PrimaryButton(
            text: submitButtonText,
            onPressed: onSubmit,
            backgroundColor: buttonColor,
            textColor: textColor,
            fontSize: fontSize,
            width: width,
            height: height,
          ),
        ],
      ),
    );
  }
}
