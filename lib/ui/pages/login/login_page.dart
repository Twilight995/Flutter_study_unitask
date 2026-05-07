import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:unitask/app/extension/sized_box_extension.dart';
import 'package:unitask/app/extension/snackbar_extension.dart';
import 'package:unitask/app/router/app_page.dart';
import 'package:unitask/services/api_service.dart';
import 'package:unitask/ui/common/label_text_filed.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = .new();
  final TextEditingController _pwController = .new();

  @override
  void dispose() {
    _emailController.dispose();
    _pwController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    final email = _emailController.text.trim();
    final password = _pwController.text.trim();

    //이메일 /비밀번호 빈값
    if (email.isEmpty || password.isEmpty) {
      return context.showSnackbar('이메일 또는 비밀번호를 입력해주세요', isError: true);
    }

    final response = await ApiService.login(email: email, password: password);
    //기말 expiresat을 60초로 하면 재인증을 60초마다 해야한다.
    //로그인 실패 에러스낵바
    if (response == null) {
      if (mounted) {
        context.showSnackbar('로그인을 실패했습니다.', isError: true);
      }
      return;
    }

    // TODO: 로그인 성공 -> 메인화면 이동
    if (mounted) {
      context.goNamed(AppPage.home.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(LucideIcons.graduationCap, size: 50),
              Text(
                'UniTask',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text('과제 관리를 스마트하게'),
              50.heightBox,
              LabelTextFiled(
                controller: _emailController,
                label: '이메일',
                hintText: 'example@university.com',
                icon: LucideIcons.mail,
              ),
              20.heightBox,
              LabelTextFiled(
                controller: _pwController,
                label: '비밀번호',
                hintText: '000000',
                icon: LucideIcons.lockKeyhole,
                enableObscure: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    context.showSnackbar('곧 기능을 출시합니다!');
                  },
                  child: Text('비밀번호 찾기'),
                ),
              ),
              20.heightBox,
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onLogin,
                  style: ElevatedButton.styleFrom(
                    textStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  child: const Text('로그인'),
                ),
              ),
              20.heightBox,
              Row(
                children: [
                  Expanded(child: Divider()),
                  Text('또는', style: TextStyle(color: Colors.grey)),
                  Expanded(child: Divider()),
                ],
              ),
              20.heightBox,
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("계정이 없으신가요? "),
                  TextButton(
                    onPressed: () {
                      debugPrint('회원가입 버튼 클릭');
                      context.pushNamed(AppPage.signup.name);
                    },
                    child: const Text("회원가입"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
