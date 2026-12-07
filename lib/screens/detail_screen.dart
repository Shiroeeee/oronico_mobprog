import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import '../constant.dart';
import '../widget/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _currentLikes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _currentLikes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _currentLikes--;
      } else {
        _currentLikes++;
      }
      _isLiked = !_isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.userName),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 1. The main image
              (widget.imageUrl.isEmpty)
                  ? SizedBox(height: ScreenUtil().setHeight(0))
                  : Container(
                      width: double.infinity,
                      height: 300,
                      color: Colors.grey[200],
                      child: widget.imageUrl.startsWith('http')
                          ? Image.network(
                              widget.imageUrl,
                              fit: BoxFit.cover,
                              headers: const {'Accept': 'image/*'},
                              errorBuilder: (context, error, stackTrace) =>
                                  const Center(child: Text("Image Failed to Load")),
                            )
                          : Image.asset(widget.imageUrl, fit: BoxFit.cover),
                    ),

              // 2. The caption
              (widget.postContent.isEmpty)
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(20),
                        vertical: ScreenUtil().setHeight(15),
                      ),
                      child: CustomText(
                        text: widget.postContent,
                        fontSize: ScreenUtil().setSp(14),
                        color: Colors.black,
                      ),
                    ),

              // 3. User Info
              Container(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
                child: Row(
                  children: [
                    (widget.profileImageUrl.isEmpty)
                        ? const Icon(Icons.person)
                        : CircleAvatar(
                            radius: ScreenUtil().setWidth(20),
                            backgroundImage: widget.profileImageUrl.startsWith('http')
                                ? NetworkImage(widget.profileImageUrl) as ImageProvider
                                : AssetImage(widget.profileImageUrl) as ImageProvider,
                          ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date,
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(Icons.public, color: Colors.grey, size: ScreenUtil().setSp(18)),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
              ),
              
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              
              // 4. Like Button (ENHANCEMENT 3)
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                  vertical: ScreenUtil().setHeight(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: _toggleLike, // <-- Now clickable!
                      icon: Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: _currentLikes == 0 ? 'Like' : _currentLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: _isLiked ? fbPrimary : fbDarkPrimary,
                      ),
                    ),
                    // ... Comment and Share buttons stay the same
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.comment, color: fbDarkPrimary, size: ScreenUtil().setSp(12)),
                      label: CustomText(text: 'Comment', fontSize: ScreenUtil().setSp(12), color: fbDarkPrimary),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.share, color: fbDarkPrimary, size: ScreenUtil().setSp(12)),
                      label: CustomText(text: 'Share', fontSize: ScreenUtil().setSp(12), color: fbDarkPrimary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}