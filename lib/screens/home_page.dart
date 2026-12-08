import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;

  void _logout() {
    setState(() {
      _isAuthenticated = false;
      _currentUser = null;
    });

    Navigator.pop(context);
  }

  void _openLoginPage() {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginPage(
          onLogin: (User user) {
            setState(() {
              _currentUser = user;
              _isAuthenticated = true;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            if (!_isAuthenticated)
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ),
              )
            else
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  color: Colors.deepPurple,
                ),
                accountName: Text(_currentUser!.name),
                accountEmail: Text(_currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    _currentUser!.getInitials(),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ),

            if (!_isAuthenticated)
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text('Login'),
                onTap: _openLoginPage,
              )
            else
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: _logout,
              ),
          ],
        ),
      ),

      body: Center(
        child: Text(
          _isAuthenticated
              ? 'Bienvenue ${_currentUser!.name}'
              : 'Bienvenue dans notre application',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}