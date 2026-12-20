import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
  });

  void _navigate(BuildContext context, int index) {
    final routes = [
      '/home',
      '/search',
      '/create_recipe',
      '/liked',
      '/user',
    ];

    if (index != currentIndex) {
      Navigator.pushReplacementNamed(context, routes[index]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.grey[100],
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            _buildNavItem(context, 0, 'assets/icons/home.svg'),
            _buildNavItem(context, 1, 'assets/icons/search.svg'),
            _buildNavItem(context, 2, 'assets/icons/chef.svg',
                width: 40, height: 40),
            _buildNavItem(context, 3, 'assets/icons/heart.svg'),
            _buildNavItem(context, 4, 'assets/icons/user.svg'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, int index, String svgPath,
      {double width = 24, double height = 24}) {
    return IconButton(
      onPressed: () => _navigate(context, index),
      icon: SvgPicture.asset(
        svgPath,
        height: height,
        width: width,
        colorFilter: ColorFilter.mode(
          currentIndex == index ? Color(0xFF3DA0A7) : Colors.grey[600]!,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
