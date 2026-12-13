import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:recana_mobprog/screens/detail_screen.dart';
import 'package:recana_mobprog/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.profileImage,
    this.date = 'Just now',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  final String name;
  final String post;
  final String description;
  final String profileImage;
  final String date;
  final int numOfLikes;
  final String imageUrl;

  bool _isNetworkImage(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  Widget _buildAvatar() {
    if (profileImage.trim().isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setWidth(22),
        backgroundColor: Colors.grey[300],
        child: const Icon(Icons.person, color: Colors.black54),
      );
    }

    if (_isNetworkImage(profileImage)) {
      return CircleAvatar(
        radius: ScreenUtil().setWidth(22),
        backgroundColor: Colors.grey[300],
        backgroundImage: NetworkImage(profileImage),
        onBackgroundImageError: (_, _) {},
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setWidth(22),
      backgroundColor: Colors.grey[300],
      backgroundImage: AssetImage(profileImage),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              userName: name,
              postContent: post,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: profileImage,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            _buildAvatar(),
            SizedBox(width: ScreenUtil().setSp(18)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Post: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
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