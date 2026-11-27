import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/actions/shared_actions.dart';
import '../application/register_state.dart';

class RegisterScreen extends ConsumerWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(usernameCopyProvider, (previous, next) {});
    ref.listen(passwordCopyProvider, (previous, next) {});
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Text('Menu')),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Text('Filters')),
            ListTile(
              leading: Icon(Icons.filter_list),
              title: Text('Filter'),
              onTap: () { Navigator.of(context).pop(); _flow1(context); },
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          spacing: 2,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/mica_logo.png',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Username',
                        hintStyle: TextStyle(fontSize: 13),
                        prefixIcon: Icon(Icons.person, size: 17),
                        filled: true,
                      ),
                      keyboardType: TextInputType.text,
                      onChanged: (value) => _flow2(ref, value),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'email',
                        hintStyle: TextStyle(fontSize: 14),
                        prefixIcon: Icon(Icons.email, size: 17),
                        filled: true,
                      ),
                      keyboardType: TextInputType.text,
                      onChanged: (value) => _flow3(ref, value),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Password',
                        hintStyle: TextStyle(fontSize: 13),
                        prefixIcon: Icon(Icons.lock, size: 17),
                        suffixIcon: Icon(Icons.visibility),
                        filled: true,
                      ),
                      obscureText: true,
                      keyboardType: TextInputType.text,
                      onChanged: (value) => _flow4(ref, value),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    decoration: BoxDecoration(
                      color: Color(0xFFE0E0E0),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: FilledButton(
                      onPressed: () => _loginFlow(context, ref),
                      style: FilledButton.styleFrom(
                        elevation: 1,
                        minimumSize: Size(64, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text('Sign In'),
                    ),
                  ),
                ),
                Divider(),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('Already have any account ? '),
                  TextButton(
                    onPressed: () => context.pushReplacement('/login'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.only(left: 4),
                      minimumSize: Size(64, 20),
                    ),
                    child: Text('Login'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _flow1(BuildContext context) {
    context.pop();
  }

  void _flow2(WidgetRef ref, String value) {
    ref.read(usernameCopyProvider.notifier).set(value);
  }

  void _flow3(WidgetRef ref, String value) {
    ref.read(passwordCopyProvider.notifier).set(value);
  }

  void _flow4(WidgetRef ref, String value) {
    ref.read(passwordCopyProvider.notifier).set(value);
  }

  Future<void> _loginFlow(BuildContext context, WidgetRef ref) async {
    final confirmed1 = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Are you sure?'),
        content: Text('This cannot be undone. {{state.username}}'),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text('Cancel')),
          FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text('OK')),
        ],
      ),
    );
    if (!context.mounted) return;
    if (confirmed1 == true) {
    }
    try {
      await signIn(ref, ref.read(usernameCopyProvider), ref.read(passwordCopyProvider));
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur de login')));
      return;
      return;
    }
    if (!context.mounted) return;
    if (ref.read(usernameCopyProvider) == 'mila' && ref.read(passwordCopyProvider) == 'mila') {
      context.pushReplacement('/');
    } else {
      return;
    }
  }
}
