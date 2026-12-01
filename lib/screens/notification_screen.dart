import 'package:material_ui/material_ui.dart';
import '../widget/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Creating a list of mock data for the 20 notifications
  final List<Map<String, String>> notifications = [
    {'name': 'Subaru', 'action': 'liked your post.', 'time': '10m', 'image': 'assets/images/subaru.jpg'},
    {'name': 'Kirito', 'action': 'commented: "Let\'s clear this floor!"', 'time': '30m', 'image': 'assets/images/kirito.png'},
    {'name': 'Asuna', 'action': 'shared your photo.', 'time': '1h', 'image': 'assets/images/asuna.jpg'},
    {'name': 'Emilia', 'action': 'started following you.', 'time': '2h', 'image': 'assets/images/emilia.jpg'},
    {'name': 'Rem', 'action': 'liked your comment.', 'time': '3h', 'image': 'assets/images/rem.jpg'},
    {'name': 'Levi', 'action': 'tagged you in a post.', 'time': '4h', 'image': 'assets/images/levi.jpg'},
    {'name': 'Mikasa', 'action': 'reacted ❤️ to your post.', 'time': '5h', 'image': 'assets/images/mikasa.jpg'},
    {'name': 'Naruto', 'action': 'mentioned you in a comment.', 'time': '6h', 'image': 'assets/images/naruto.jpg'},
    {'name': 'Sasuke', 'action': 'shared your post.', 'time': '7h', 'image': 'assets/images/sasuke.jpg'},
    {'name': 'Goku', 'action': 'is live now: "Training Room"', 'time': '8h', 'image': 'assets/images/goku.jpg'},
    {'name': 'Luffy', 'action': 'liked your photo.', 'time': '9h', 'image': 'assets/images/luffy.jpg'},
    {'name': 'Zoro', 'action': 'commented: "Where are we?"', 'time': '10h', 'image': 'assets/images/zoro.jpg'},
    {'name': 'Tanjiro', 'action': 'reacted 🌊 to your post.', 'time': '11h', 'image': 'assets/images/tanjiro.jpg'},
    {'name': 'Nezuko', 'action': 'started following you.', 'time': '12h', 'image': 'assets/images/nezuko.jpg'},
    {'name': 'Gojo', 'action': 'tagged you in a photo.', 'time': '13h', 'image': 'assets/images/gojo.jpg'},
    {'name': 'Yuji', 'action': 'liked your post.', 'time': '14h', 'image': 'assets/images/yuji.jpg'},
    {'name': 'Ichigo', 'action': 'commented: "Bankai!"', 'time': '15h', 'image': 'assets/images/ichigo.jpg'},
    {'name': 'Edward', 'action': 'shared a link to your page.', 'time': '16h', 'image': 'assets/images/edward.jpg'},
    {'name': 'Light', 'action': 'liked your post.', 'time': '17h', 'image': 'assets/images/light.jpg'},
    {'name': 'L', 'action': 'is watching your profile.', 'time': '18h', 'image': 'assets/images/l.jpg'},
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
          return NotificationWidget(
            name: notif['name']!,
            avatarUrl: notif['image']!,
            description: notif['action']!,
            time: notif['time']!,
          );
        },
      ),
    );
  }
}