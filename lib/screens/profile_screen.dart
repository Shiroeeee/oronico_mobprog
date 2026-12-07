import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import '../constant.dart';
import '../widget/custom_text.dart';
import '../widget/custom_button.dart';
import '../widget/post_card.dart'; 

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String myName = 'Joshua Oronico'; 
  final String followersCount = '3.2K';
  final String followingCount = '550';
  final String myCoverPhoto = 'https://cdn.theanimegallery.com/theanimegallery/03dc1c19-0f31-4128-87fd-6683c204cd4a-anime-car-wallpaper.webp'; 

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
Container(
  height: 200,
  decoration: BoxDecoration(
    color: Colors.grey,
    image: DecorationImage(
      // 3. The check uses the variable
      image: myCoverPhoto.startsWith('http')
          ? NetworkImage(myCoverPhoto) as ImageProvider
          : AssetImage(myCoverPhoto) as ImageProvider,
      fit: BoxFit.cover,
    ),
  ),
),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setWidth(50),
                          backgroundColor: Colors.grey[300],
                          
                          backgroundImage: const AssetImage('assets/images/profile_screen/my_profile.jpg'), 
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: myName,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    
                    Row(
                      children: [
                        CustomText(
                          text: followersCount,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Icon(Icons.circle, size: ScreenUtil().setSp(5), color: Colors.grey),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: followingCount,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(15)),
                    
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonName: "Follow",
                            buttonType: 'elevated',
                            fontColor: Colors.white,
                            onPressed: () {},
                          ),
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Expanded(
                          child: CustomButton(
                            buttonName: "Message",
                            buttonType: 'outlined',
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              SizedBox(height: ScreenUtil().setHeight(15)),
              
              TabBar(
                indicatorColor: fbPrimary,
                labelColor: Colors.black,
                tabs: [
                  Tab(child: CustomText(text: 'Posts', fontSize: ScreenUtil().setSp(14), color: Colors.black)),
                  Tab(child: CustomText(text: 'About', fontSize: ScreenUtil().setSp(14), color: Colors.black)),
                  Tab(child: CustomText(text: 'Photos', fontSize: ScreenUtil().setSp(14), color: Colors.black)),
                ],
              ),
              
              SizedBox(
                height: ScreenUtil().setHeight(600), 
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(10)),
      children: [
        NewsfeedCard(
          userName: myName,
          postContent: 'Just finished setting up my dynamic profile screen!',
          date: 'Just now',
          numOfLikes: 120,
          hasImage: false,
          
          avatarUrl: 'assets/images/profile_screen/my_profile.jpg',
        ),
        NewsfeedCard(
          userName: myName,
          postContent: 'Exploring the mysteries of Flutter development.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 85,
          hasImage: false,
          // FIXED: Removed '../'
          avatarUrl: 'assets/images/profile_screen/my_profile.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      children: [
        _buildInfoRow(Icons.work, 'Works at', 'Jura Tempest'),
        _buildInfoRow(Icons.favorite, 'In a Relationship with', 'Succubus'),
        _buildInfoRow(Icons.school, 'Studied at', 'National University Manila'),
        _buildInfoRow(Icons.location_on, 'Lives in', 'Taguig Manila, Philippines'),
        _buildInfoRow(Icons.favorite, 'Hobbies', 'Coding, Gaming, Anime'),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtil().setHeight(15)),
      child: Row(
        children: [
          Icon(icon, color: fbPrimary, size: ScreenUtil().setSp(24)),
          SizedBox(width: ScreenUtil().setWidth(15)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: subtitle, fontSize: ScreenUtil().setSp(14), color: Colors.black, fontWeight: FontWeight.bold),
              CustomText(text: title, fontSize: ScreenUtil().setSp(12), color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(10),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 3, 
      children: <Widget>[
        
        Image.asset('assets/images/kirito.png', fit: BoxFit.cover),
        Image.asset('assets/images/subaru.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/profile_screen/kagurabuchi.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/profile_screen/lord.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/profile_screen/maomao.jpg', fit: BoxFit.cover),
        Image.asset('assets/images/profile_screen/yuji.jpg', fit: BoxFit.cover),
      ],
    );
  }
}