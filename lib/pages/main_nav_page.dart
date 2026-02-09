import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import 'chat_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class MainNavPage extends StatelessWidget {
  const MainNavPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 使用 IndexedStack 保持页面状态
    final pages = [
      const ChatPage(),
      const HomePage(),
      const ProfilePage(),
    ];

    return Consumer<AppState>(
      builder: (context, appState, child) {
        return Scaffold(
          body: IndexedStack(
            index: appState.currentIndex,
            children: pages,
          ),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: appState.currentIndex,
              onTap: (index) => appState.setIndex(index),
              selectedItemColor: Theme.of(context).colorScheme.primary,
              unselectedItemColor: Colors.grey.withOpacity(0.6),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedFontSize: 10,
              unselectedFontSize: 10,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(appState.currentIndex == 0 ? Icons.chat_bubble : Icons.chat_bubble_outline),
                  label: '聊天',
                ),
                BottomNavigationBarItem(
                  icon: Icon(appState.currentIndex == 1 ? Icons.mic : Icons.mic_none),
                  label: '跟读',
                ),
                BottomNavigationBarItem(
                  icon: Icon(appState.currentIndex == 2 ? Icons.person : Icons.person_outline),
                  label: '我的',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
