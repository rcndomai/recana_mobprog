import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:recana_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String avatarImage;
  final String profileImage;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarImage,
    required this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: ScreenUtil().setWidth(20),
        backgroundImage: NetworkImage(avatarImage),
      ),
      title: CustomText(
        text: '$name • $post',
        fontSize: ScreenUtil().setSp(13),
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      subtitle: CustomText(
        text: description,
        fontSize: ScreenUtil().setSp(12),
        color: Colors.grey,
      ),
    );
  }
}