import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _nick = '';

  @override
  void initState() {
    super.initState();
    _loadNick();
  }

  Future<void> _loadNick() async {
    final nick = await AuthService.getNick();
    if (mounted) setState(() => _nick = nick ?? '');
  }

  // ── Edit nickname dialog ─────────────────────────────────────────────
  Future<void> _editNick() async {
    final ctrl = TextEditingController(text: _nick);
    String? error;

    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          backgroundColor: const Color(0xFF1A1020),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Edit Nickname',
              style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDeco('New nickname'),
              ),
              if (error != null) ...[
                const SizedBox(height: 8),
                Text(error!,
                    style: const TextStyle(
                        color: Colors.redAccent, fontSize: 13)),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5))),
            ),
            ElevatedButton(
              onPressed: () async {
                final err = await AuthService.updateNick(ctrl.text);
                if (err != null) {
                  setS(() => error = err);
                } else {
                  if (mounted) {
                    setState(() => _nick = ctrl.text.trim());
                  }
                  if (ctx.mounted) Navigator.pop(ctx);
                }
              },
              style: _btnStyle(),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
  }

  // ── Change password dialog ───────────────────────────────────────────
  Future<void> _changePassword() async {
    final currentCtrl = TextEditingController();
    final newCtrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    bool obscCurrent = true;
    bool obscNew = true;
    String? error;

    await showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          backgroundColor: const Color(0xFF1A1020),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Change Password',
              style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _passField(
                ctrl: currentCtrl,
                hint: 'Current password',
                obscure: obscCurrent,
                toggle: () => setS(() => obscCurrent = !obscCurrent),
              ),
              const SizedBox(height: 12),
              _passField(
                ctrl: newCtrl,
                hint: 'New password',
                obscure: obscNew,
                toggle: () => setS(() => obscNew = !obscNew),
              ),
              const SizedBox(height: 12),
              _passField(
                ctrl: confirmCtrl,
                hint: 'Confirm new password',
                obscure: obscNew,
                toggle: () => setS(() => obscNew = !obscNew),
              ),
              if (error != null) ...[
                const SizedBox(height: 8),
                Text(error!,
                    style: const TextStyle(
                        color: Colors.redAccent, fontSize: 13)),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5))),
            ),
            ElevatedButton(
              onPressed: () async {
                if (newCtrl.text != confirmCtrl.text) {
                  setS(() => error = 'Passwords do not match');
                  return;
                }
                final messenger = ScaffoldMessenger.of(context);
                final err = await AuthService.updatePassword(
                    currentCtrl.text, newCtrl.text);
                if (err != null) {
                  setS(() => error = err);
                } else {
                  if (ctx.mounted) Navigator.pop(ctx);
                  messenger.showSnackBar(
                    const SnackBar(
                        content: Text('Password updated'),
                        backgroundColor: Color(0xFF00C2C8)),
                  );
                }
              },
              style: _btnStyle(),
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
    currentCtrl.dispose();
    newCtrl.dispose();
    confirmCtrl.dispose();
  }

  // ── Logout ───────────────────────────────────────────────────────────
  Future<void> _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1020),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title:
            const Text('Logout?', style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to log out?',
          style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel',
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout',
                style: TextStyle(color: Color(0xFF00C2C8))),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await AuthService.logout();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
    }
  }

  // ── Delete account ───────────────────────────────────────────────────
  Future<void> _deleteAccount() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1020),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Account',
            style: TextStyle(color: Colors.redAccent)),
        content: Text(
          'This will permanently delete your account and all data. This action cannot be undone.',
          style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel',
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5))),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await AuthService.deleteAccount();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
              child: Image.asset('assets/images/loyalty_bg.png',
                  fit: BoxFit.cover)),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── App bar ──────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios,
                            color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Text(
                          'Profile',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      children: [
                        // ── Avatar & nick ────────────────────────────
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              vertical: 28, horizontal: 20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1020)
                                .withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: const Color(0xFF00C2C8)
                                    .withValues(alpha: 0.25)),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 72,
                                height: 72,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFF00C2C8)
                                      .withValues(alpha: 0.15),
                                  border: Border.all(
                                      color: const Color(0xFF00C2C8),
                                      width: 2),
                                ),
                                child: const Icon(Icons.person,
                                    color: Color(0xFF00C2C8), size: 38),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                _nick.isEmpty ? '—' : _nick,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'ROOKIE',
                                style: TextStyle(
                                    color: Color(0xFF00C2C8),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.2),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // ── Actions ──────────────────────────────────
                        _tile(
                          icon: Icons.edit_outlined,
                          label: 'Edit Nickname',
                          onTap: _editNick,
                        ),
                        _tile(
                          icon: Icons.lock_outline,
                          label: 'Change Password',
                          onTap: _changePassword,
                        ),
                        _tile(
                          icon: Icons.loyalty_outlined,
                          label: 'My Loyalty Card',
                          onTap: () =>
                              Navigator.pushNamed(context, '/loyalty'),
                        ),

                        const SizedBox(height: 16),
                        const Divider(color: Color(0xFF2A2030)),
                        const SizedBox(height: 8),

                        _tile(
                          icon: Icons.logout,
                          label: 'Logout',
                          onTap: _logout,
                          color: Colors.white70,
                        ),
                        _tile(
                          icon: Icons.delete_outline,
                          label: 'Delete Account',
                          onTap: _deleteAccount,
                          color: Colors.redAccent,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1020).withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2030)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: color, size: 22),
        title: Text(label, style: TextStyle(color: color, fontSize: 15)),
        trailing: Icon(Icons.chevron_right,
            color: color.withValues(alpha: 0.4), size: 20),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  InputDecoration _inputDeco(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.3), fontSize: 14),
        filled: true,
        fillColor: const Color(0xFF0D0810).withValues(alpha: 0.7),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: const Color(0xFF00C2C8).withValues(alpha: 0.25)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: const Color(0xFF00C2C8).withValues(alpha: 0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF00C2C8)),
        ),
      );

  Widget _passField({
    required TextEditingController ctrl,
    required String hint,
    required bool obscure,
    required VoidCallback toggle,
  }) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: _inputDeco(hint).copyWith(
        suffixIcon: GestureDetector(
          onTap: toggle,
          child: Icon(
              obscure ? Icons.visibility_off : Icons.visibility,
              color: Colors.white.withValues(alpha: 0.35),
              size: 20),
        ),
      ),
    );
  }

  ButtonStyle _btnStyle() => ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF00C2C8),
        foregroundColor: Colors.black,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      );
}
