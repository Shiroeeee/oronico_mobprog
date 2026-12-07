import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import '../constant.dart';
import '../widget/custom_text.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import 'profile_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: fbTextColorWhite,
        elevation: 2,
        title: CustomText(
          text: 'Fishbook',
          fontSize: ScreenUtil().setSp(25),
          color: const Color.fromARGB(255, 178, 1, 45),
          fontFamily: 'Klavika',
          fontWeight: FontWeight(700),
        ),
      ),
body: PageView(
  controller: _pageController,
  onPageChanged: (page) {
    setState(() {
      _selectedIndex = page;
    });
  },
  children: const <Widget>[
    NewsfeedScreen(),       
    NotificationScreen(),  
    ProfileScreen(),       
  ],
),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
    icon: Icon(Icons.person), 
    label: 'Profile',
          ),
        ],
        selectedItemColor: fbPrimary,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}

