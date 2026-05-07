import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        return;
      },
      //기말, 두번눌러 앱종료하기 만들기
      child: Scaffold(
        appBar: AppBar(
          title: const Text('내 과제'),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(LucideIcons.bell)),
          ],
        ),
        body: SafeArea(child: Placeholder()),
      ),
    );
  }
}
