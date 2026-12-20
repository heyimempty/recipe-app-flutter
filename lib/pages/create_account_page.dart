import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../main.dart';
import 'login_page.dart';
import '../widgets/auth_form_widget.dart';

class CreateAccountPage extends StatefulWidget {
  final SharedPreferences prefs;

  const CreateAccountPage({super.key, required this.prefs});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _createAccount() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      final username = _usernameController.text;
      final firstName = _firstNameController.text;
      final lastName = _lastNameController.text;

      try {
        await widget.prefs.setString('username', username);
        await widget.prefs.setString('firstName', firstName);
        await widget.prefs.setString('lastName', lastName);

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(prefs: widget.prefs),
            ),
          ).then((_) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Account created, $firstName $lastName!'),
                ),
              );
            }
          });
        }
      } catch (e) {
        setState(() {
          _errorMessage = 'Error creating account. Please try again.';
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(_errorMessage!)),
          );
        }
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : AuthForm(
                  formKey: _formKey,
                  usernameController: _usernameController,
                  passwordController: _passwordController,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  confirmPasswordController: _confirmPasswordController,
                  submitButtonText: 'Create Account',
                  errorMessage: _errorMessage,
                  onSubmit: _createAccount,
                  width: 250,
                  height: 60,
                ),
        ),
      ),
    );
  }
}
