import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:unitask/app/extension/sized_box_extension.dart';
import 'package:unitask/app/extension/snackbar_extension.dart';
import 'package:unitask/app/router/app_page.dart';
import 'package:unitask/ui/common/label_text_filed.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
              const LabelTextFiled(
                label: '이메일',
                hintText: 'example@university.com',
                icon: LucideIcons.mail,
              ),
              20.heightBox,
              const LabelTextFiled(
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
                  onPressed: () {},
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
