import 'package:flutter/material.dart';

class PreviewView extends StatelessWidget {
  const PreviewView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('검증 화면'),
      leading: IconButton(
        tooltip: '뒤로',
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
    ),
    body: const Center(child: Text('공통 화면 이동 확인')),
  );
}
