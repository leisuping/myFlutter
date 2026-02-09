import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildUserHeader(),
              const SizedBox(height: 32),
              _buildSectionTitle('账号设置'),
              _buildMenuCard([
                _buildMenuItem(Icons.settings, '账号设置'),
                _buildMenuItem(Icons.verified_user, '授权设置'),
              ]),
              const SizedBox(height: 24),
              _buildSectionTitle('我的权益'),
              _buildMenuCard([
                _buildMenuItem(Icons.card_membership, '会员权益'),
              ]),
              const SizedBox(height: 24),
              _buildSectionTitle('协议及声明'),
              _buildMenuCard([
                _buildMenuItem(Icons.description, '用户协议'),
                _buildMenuItem(Icons.privacy_tip, '隐私政策'),
                _buildMenuItem(Icons.info, '关于我们'),
              ]),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return Row(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            image: const DecorationImage(
              image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuBrmZ48Ns21XtDswr25EFf0gSrxN1byyRhhSxonLgdCMbMAYtlv817RWNtMUhkaKFXoQ4T-MEXP03jxZ3-McnD1Xo-szJ3F0yBkXxt-jaQ94sdyBOYEmfv_8BSSV-9-3uVK0W-A9DVfaX5utzUiz7l-gV-LjTHDvwAP2AvLQp-3SbyWbF--EoYqrgGdnxQVm7TMihRENSetAsLnMVqzYHbe9YuJ-xcmdIBz4GtiVwzUXuC6bC27SPqr-XeajnywOF2HLog01Eg6snM'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('点击登录', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
                  Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
              Text('会员有效期：2099-12-31', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
        TextButton(
          onPressed: () {},
          child: const Row(
            children: [
              Text('个人主页', style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.bold)),
              Icon(Icons.chevron_right, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.black, letterSpacing: 1.5),
      ),
    );
  }

  Widget _buildMenuCard(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Column(
        children: items,
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.blue.withOpacity(0.7)),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1F2937))),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
