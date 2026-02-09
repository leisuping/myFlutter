import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '亲子口语跟读',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        centerTitle: true,
        backgroundColor: Colors.white.withOpacity(0.95),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildBanner(),
            const SizedBox(height: 16),
            _buildCategoryList(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF53A1FF), Color(0xFF007AFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '我的收藏',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.black, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('高频单词反复记 · 语境理解', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                    Icon(Icons.chevron_right, color: Colors.white, size: 14),
                  ],
                ),
              ),
            ],
          ),
          const Positioned(
            right: -20,
            bottom: -20,
            child: Icon(Icons.menu_book, size: 120, color: Colors.white24),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(BuildContext context) {
    final categories = [
      {'title': '家庭天地', 'icon': Icons.home},
      {'title': '校园时光', 'icon': Icons.school},
      {'title': '游戏互动', 'icon': Icons.videogame_asset},
      {'title': '情感关系', 'icon': Icons.favorite},
      {'title': '日常对话', 'icon': Icons.chat},
    ];

    return Column(
      children: categories.map((cat) => _buildCategoryItem(context, cat['title'] as String, cat['icon'] as IconData)).toList(),
    );
  }

  Widget _buildCategoryItem(BuildContext context, String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.blue.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.blue, size: 40),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.black)),
                const SizedBox(height: 4),
                const Row(
                  children: [
                    Icon(Icons.auto_stories, size: 10, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('每日更新中', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AppState>().selectCourse(title);
              // TODO: Navigate to CourseList
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              elevation: 5,
              shadowColor: Colors.blue.withOpacity(0.2),
            ),
            child: const Text('Follow', style: TextStyle(fontSize: 12, fontWeight: FontWeight.black)),
          ),
        ],
      ),
    );
  }
}
