import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'custom_text.dart'; // Ensure this is imported

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.avatarUrl,
    required this.description,
    required this.time,
  });
  
  final String name;
  final String avatarUrl;
  final String description;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Image
          CircleAvatar(
            radius: ScreenUtil().setSp(20),
            backgroundImage: avatarUrl.startsWith('http')
                ? NetworkImage(avatarUrl) as ImageProvider
                : AssetImage(avatarUrl) as ImageProvider,
            backgroundColor: Colors.grey[300],
            child: avatarUrl.isEmpty ? const Icon(Icons.person, color: Colors.white) : null,
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          
          // Text Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(16),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                SizedBox(height: ScreenUtil().setHeight(3)),
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(14),
                  color: Colors.black87,
                ),
                SizedBox(height: ScreenUtil().setHeight(5)),
                CustomText(
                  text: time,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          
          // Options icon
          const Icon(Icons.more_horiz, color: Colors.grey),
        ],
      ),
    );
  }
}