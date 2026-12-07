import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import '../constant.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart'; 

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
    this.date = 'October 10, 2023',
    this.numOfLikes = 0,
    this.atProfiles = false,
    this.imageUrl = '',
    this.postContent = '', 
  });

  final String postContent;
  final String? avatarImage;
  final String name;
  final String post;
  final String description;
  final Icon icon;
  final int numOfLikes;
  final bool atProfiles;
  final String imageUrl;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          // If it's a profile info, don't navigate. If it's a post, navigate.
          if (!atProfiles) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: postContent,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: imageUrl,
                  profileImageUrl: avatarImage ?? '',
                ),
              ),
            );
          }
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: Colors.grey[300],
              // DYNAMIC CHECK: Handles local assets and web URLs
              backgroundImage: avatarImage != null && avatarImage!.isNotEmpty
                  ? (avatarImage!.startsWith('http')
                      ? NetworkImage(avatarImage!) as ImageProvider
                      : AssetImage(avatarImage!) as ImageProvider)
                  : null,
              child: avatarImage == null || avatarImage!.isEmpty
                  ? const Icon(Icons.person)
                  : null,
            ),
            SizedBox(width: ScreenUtil().setSp(10)),
            
            // Expanded ensures the text doesn't overflow the screen
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(16),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: fbDarkPrimary,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: fbDarkPrimary,
                    fontWeight: FontWeight.normal,
                  ),
                ],
              ),
            ),
            
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}