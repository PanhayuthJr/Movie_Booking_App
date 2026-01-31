import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/auth_widgets.dart';
import '../providers/auth_provider.dart';

class OtherScreen extends ConsumerStatefulWidget {
  const OtherScreen({super.key});

  @override
  ConsumerState<OtherScreen> createState() => _OtherScreenState();
}

class _OtherScreenState extends ConsumerState<OtherScreen> {
  bool _isLoginView = true;

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = ref.watch(authStateProvider);
    final userProfile = ref.watch(userProfileProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(isAuthenticated 
          ? 'Profile' 
          : (_isLoginView ? 'LOGIN' : 'REGISTER')),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: isAuthenticated
            ? _buildAuthenticatedMenu(userProfile)
            : _buildUnauthenticatedForm(),
      ),
    );
  }

  Widget _buildUnauthenticatedForm() {
    return Center(
      child: SingleChildScrollView(
        child: _isLoginView
            ? LoginForm(
                key: const ValueKey('LoginForm'),
                onSwitchToRegister: () => setState(() => _isLoginView = false),
              )
            : RegisterForm(
                key: const ValueKey('RegisterForm'),
                onSwitchToLogin: () => setState(() => _isLoginView = true),
              ),
      ),
    );
  }

  Widget _buildAuthenticatedMenu(Map<String, String>? profile) {
    return ListView(
      children: [
        _buildProfileHeader(profile),
        const Divider(),
        _buildMenuItem(Icons.history, 'My Tickets', () {}),
        _buildMenuItem(Icons.settings, 'Settings', () {}),
        _buildMenuItem(Icons.help_outline, 'Help Center', () {}),
        _buildMenuItem(Icons.info_outline, 'About Us', () {}),
        const Divider(),
        _buildMenuItem(
          Icons.logout, 
          'Logout', 
          () {
            ref.read(authStateProvider.notifier).state = false;
            ref.read(userProfileProvider.notifier).state = null;
          }, 
          color: Colors.blueGrey
        ),
      ],
    );
  }

  Widget _buildProfileHeader(Map<String, String>? profile) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.redAccent.withOpacity(0.1),
            child: const Icon(Icons.person, size: 40, color: Colors.redAccent),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile?['name'] ?? 'Guest User',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  profile?['email'] ?? 'No email',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.redAccent),
      title: Text(title, style: TextStyle(color: color)),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}
