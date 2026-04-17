import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:unitask/ui/common/label_text_filed.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _nameController = .new();
  final TextEditingController _emailController = .new();
  final TextEditingController _passwordController = .new();
  final TextEditingController _passwordConfirmController = .new();

  void onSignup() {
    final name = _nameController.text;
    final email = _emailController.text;
    final password = _passwordController.text;
    final passwordConfirm = _passwordConfirmController.text;

    debugPrint('이름: $name');
    debugPrint('이메일: $email');
    debugPrint('비밀번호: $password');
    debugPrint('비밀번호 확인: $passwordConfirm');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _passwordConfirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          '회원가입',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: LabelTextFiled(
                controller: _nameController,
                label: '이름',
                icon: LucideIcons.userRoundPen,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: LabelTextFiled(
                controller: _emailController,
                label: '이메일',
                icon: LucideIcons.mail,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: LabelTextFiled(
                controller: _passwordController,
                label: '비밀번호',
                icon: LucideIcons.lockKeyholeOpen,
                enableObscure: true,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: LabelTextFiled(
                controller: _passwordConfirmController,
                label: '비밀번호 확인',
                icon: LucideIcons.lockKeyholeOpen,
                enableObscure: true,
              ),
            ),
            ElevatedButton(
              onPressed: onSignup,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(55),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              child: const Text('계정 만들기'),
            ),
          ],
        ),
      ),
    );
  }
}
