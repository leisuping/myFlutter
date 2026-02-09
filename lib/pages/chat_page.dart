import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.yellow[400],
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '流利说英语',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.black,
              fontStyle: FontStyle.italic,
              color: Colors.blue,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white.withOpacity(0.95),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 英雄卡片区
            _buildHeroCard(),
            const SizedBox(height: 16),
            // 状态网格
            _buildStatsGrid(),
            const SizedBox(height: 16),
            // 广告横幅
            _buildAdBanner(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF4FB8F8),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildTag('边学边聊'),
              const SizedBox(width: 8),
              _buildTag('口语练习'),
            ],
          ),
          const SizedBox(height: 16),
          // 模拟图片区域
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: const Color(0xFFF5DFC4),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 8),
            ),
            child: const Icon(Icons.face, size: 100, color: Colors.brown),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow),
              label: const Text('开始聊天'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange[400],
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _buildStatItem(Icons.auto_graph, '今日学情', '0H 0M 0S'),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildHelpItem(),
        ),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String title, String value) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: Colors.blue),
              const SizedBox(width: 6),
              Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.black, color: Colors.blue)),
        ],
      ),
    );
  }

  Widget _buildHelpItem() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.support_agent, color: Colors.blue),
          SizedBox(width: 8),
          Text('联系客服', style: TextStyle(fontSize: 12, fontWeight: FontWeight.black)),
        ],
      ),
    );
  }

  Widget _buildAdBanner() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: const Color(0xFF5B5AEE),
        borderRadius: BorderRadius.circular(32),
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('CampusTop', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.black)),
                const Text('全职外教 1对1', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.black, fontStyle: FontStyle.italic)),
                const SizedBox(height: 4),
                const Text('立即领取：2节互动课+测评', style: TextStyle(color: Colors.white, fontSize: 10, backgroundColor: Colors.orange, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const Icon(Icons.school, size: 80, color: Colors.white24),
        ],
      ),
    );
  }
}
