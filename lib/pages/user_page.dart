import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/custom_bottom_nav_bar_widget.dart';

class UserPage extends StatefulWidget {
  final SharedPreferences prefs;

  const UserPage({super.key, required this.prefs});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final int _currentIndex = 4;
  String _firstName = '';
  String _lastName = '';
  String _username = '';
  int _likedRecipesCount = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadLikedRecipesCount();
  }

  _loadUserData() {
    setState(() {
      _firstName = widget.prefs.getString('first_name') ?? 'Gil';
      _lastName = widget.prefs.getString('last_name') ?? 'Silva';
      _username = widget.prefs.getString('username') ?? '';
    });
  }

  Future<void> _loadLikedRecipesCount() async {
    final prefs = await SharedPreferences.getInstance();
    final likedIds = prefs.getStringList('liked_recipe_ids') ?? [];
    setState(() {
      _likedRecipesCount = likedIds.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              const Text(
                'User Profile',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 40),
              Center(
                child: Column(
                  children: [
                    _buildUserIcon(),
                    const SizedBox(height: 16),
                    Text(
                      '$_firstName $_lastName',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '@$_username',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Liked Recipes: $_likedRecipesCount',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              _buildEditProfileButton(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: _currentIndex),
    );
  }

  Widget _buildUserIcon() {
    String initials = '';
    if (_firstName.isNotEmpty) initials += _firstName[0].toUpperCase();
    if (_lastName.isNotEmpty) initials += _lastName[0].toUpperCase();

    return CircleAvatar(
      radius: 70,
      backgroundColor: const Color(0xFF3DA0A7),
      child: Text(
        initials,
        style: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildEditProfileButton() {
    return ElevatedButton(
      onPressed: _onEditProfileInfo,
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      child: const Text(
        'Edit Profile Info',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _onEditProfileInfo() {}
}
