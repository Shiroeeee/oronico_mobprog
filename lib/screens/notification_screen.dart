import 'package:material_ui/material_ui.dart';
import '../widget/custom_info.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, String>> notifications = [
    // YOUR CLICKABLE POST
// Inside your notifications list:
{
  'name': 'Joshua Oronico', 
  'action': 'posted a new photo.', 
  'time': 'Just now', 
  'image': 'assets/images/profile_screen/my_profile.jpg', 
  'isPost': 'true',
  'postImage': 'https://server.wallpaperalchemy.com/storage/wallpapers/10087/rezero-desert-escape-battle-4k-anime-wallpaper.jpeg',
  'caption': 'Natsuki Subarushii!',
},
    
    // Other regular notifications
    {'name': 'Subaru', 'action': 'liked your post.', 'time': '10m', 'image': 'assets/images/subaru.jpg', 'isPost': 'false'},
    {'name': 'Kirito', 'action': 'commented: "Let\'s clear this floor!"', 'time': '30m', 'image': 'assets/images/kirito.png', 'isPost': 'false'},
    {'name': 'Asuna', 'action': 'shared your photo.', 'time': '1h', 'image': 'assets/images/asuna.jpg', 'isPost': 'false'},
    {'name': 'Emilia', 'action': 'started following you.', 'time': '2h', 'image': 'assets/images/emilia.jpg', 'isPost': 'false'},
    {'name': 'Rem', 'action': 'liked your comment.', 'time': '3h', 'image': 'assets/images/rem.jpg', 'isPost': 'false'},
    {'name': 'Levi', 'action': 'tagged you in a post.', 'time': '4h', 'image': 'assets/images/levi.jpg', 'isPost': 'false'},
    {'name': 'Mikasa', 'action': 'reacted ❤️ to your post.', 'time': '5h', 'image': 'assets/images/mikasa.jpg', 'isPost': 'false'},
    {'name': 'Naruto', 'action': 'mentioned you in a comment.', 'time': '6h', 'image': 'assets/images/naruto.jpg', 'isPost': 'false'},
    {'name': 'Sasuke', 'action': 'shared your post.', 'time': '7h', 'image': 'assets/images/sasuke.jpg', 'isPost': 'false'},
    {'name': 'Goku', 'action': 'is live now: "Training Room"', 'time': '8h', 'image': 'assets/images/goku.jpg', 'isPost': 'false'},
    {'name': 'Luffy', 'action': 'liked your photo.', 'time': '9h', 'image': 'assets/images/luffy.jpg', 'isPost': 'false'},
    {'name': 'Zoro', 'action': 'commented: "Where are we?"', 'time': '10h', 'image': 'assets/images/zoro.jpg', 'isPost': 'false'},
    {'name': 'Tanjiro', 'action': 'reacted 🌊 to your post.', 'time': '11h', 'image': 'assets/images/tanjiro.jpg', 'isPost': 'false'},
    {'name': 'Nezuko', 'action': 'started following you.', 'time': '12h', 'image': 'assets/images/nezuko.jpg', 'isPost': 'false'},
    {'name': 'Gojo', 'action': 'tagged you in a photo.', 'time': '13h', 'image': 'assets/images/gojo.jpg', 'isPost': 'false'},
    {'name': 'Yuji', 'action': 'liked your post.', 'time': '14h', 'image': 'assets/images/yuji.jpg', 'isPost': 'false'},
    {'name': 'Ichigo', 'action': 'commented: "Bankai!"', 'time': '15h', 'image': 'assets/images/ichigo.jpg', 'isPost': 'false'},
    {'name': 'Edward', 'action': 'shared a link to your page.', 'time': '16h', 'image': 'assets/images/edward.jpg', 'isPost': 'false'},
    {'name': 'Light', 'action': 'liked your post.', 'time': '17h', 'image': 'assets/images/light.jpg', 'isPost': 'false'},
    {'name': 'L', 'action': 'is watching your profile.', 'time': '18h', 'image': 'assets/images/l.jpg', 'isPost': 'false'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
       itemBuilder: (context, index) {
  final notif = notifications[index];
  final bool isMyPost = notif['isPost'] == 'true';
  
  return NotificationWidget(
    name: notif['name']!,
    post: notif['time']!,
    description: notif['action']!,
    avatarImage: notif['image']!,
    atProfiles: !isMyPost, 
    imageUrl: notif['postImage'] ?? '',  
    date: notif['time']!,
    numOfLikes: isMyPost ? 30 : 0,
    postContent: notif['caption'] ?? '',
  );
},
      ),
    );
  }
}