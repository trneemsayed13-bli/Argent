import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/user_entity.dart';
import '../../providers/user_provider.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _isLoading = false;

  Future<void> _handleSignup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final user = UserEntity(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
      password: _passCtrl.text.trim(),
    );

    final success = await context.read<UserProvider>().register(user);
    if (success) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.read<UserProvider>().error)),
      );
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _field(_nameCtrl, 'Full Name', Icons.person),
              _field(_emailCtrl, 'Email', Icons.email, email: true),
              _field(_phoneCtrl, 'Phone', Icons.phone, phone: true),
              _field(_addressCtrl, 'Address', Icons.location_on, maxLines: 2),
              _field(_passCtrl, 'Password', Icons.lock, password: true),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleSignup,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Sign Up', style: TextStyle(color: Colors.white)),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                child: const Text('Already have an account? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label, IconData icon,
      {bool email = false, bool password = false, bool phone = false, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: ctrl, obscureText: password, maxLines: maxLines,
        keyboardType: email ? TextInputType.emailAddress : (phone ? TextInputType.phone : TextInputType.text),
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: const OutlineInputBorder()),
        validator: (v) {
          if (v == null || v.isEmpty) return 'Required';
          if (email && !v.contains('@')) return 'Invalid email';
          if (password && v.length < 4) return 'Too short';
          return null;
        },
      ),
    );
  }

  @override
  void dispose() {
    [_nameCtrl, _emailCtrl, _phoneCtrl, _addressCtrl, _passCtrl].forEach((c) => c.dispose());
    super.dispose();
  }
}