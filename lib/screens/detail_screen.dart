import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:recana_mobprog/constant.dart';
import 'package:recana_mobprog/widgets/custom_text.dart';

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
  late int _likes;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  bool _isNetworkImage(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  Widget _buildPostImage() {
    if (widget.imageUrl.trim().isEmpty) {
      return SizedBox(height: ScreenUtil().setHeight(0));
    }

    if (_isNetworkImage(widget.imageUrl)) {
      return Image.network(
        widget.imageUrl,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }

    return Image.asset(
      widget.imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }

  Widget _buildProfileAvatar() {
    if (widget.profileImageUrl.trim().isEmpty) {
      return CircleAvatar(
        radius: ScreenUtil().setWidth(20),
        backgroundColor: Colors.grey[300],
        child: const Icon(Icons.person, color: Colors.black54),
      );
    }

    if (_isNetworkImage(widget.profileImageUrl)) {
      return CircleAvatar(
        radius: ScreenUtil().setWidth(20),
        backgroundImage: NetworkImage(widget.profileImageUrl),
      );
    }

    return CircleAvatar(
      radius: ScreenUtil().setWidth(20),
      backgroundImage: AssetImage(widget.profileImageUrl),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.userName)),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPostImage(),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildProfileAvatar(),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: widget.userName,
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CustomText(
                                    text: widget.date,
                                    fontSize: ScreenUtil().setSp(12),
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: ScreenUtil().setWidth(3)),
                                  Icon(
                                    Icons.public,
                                    color: Colors.grey,
                                    size: ScreenUtil().setSp(16),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.more_horiz, color: Colors.grey),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(15)),
                    CustomText(
                      text: widget.postContent,
                      fontSize: ScreenUtil().setSp(14),
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          _likes++;
                        });
                      },
                      icon: Icon(
                        Icons.thumb_up,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(20),
                      ),
                      label: CustomText(
                        text: (_likes == 0) ? 'Like' : _likes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.comment,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(16),
                      ),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: Icon(
                        Icons.share,
                        color: fbDarkPrimary,
                        size: ScreenUtil().setSp(16),
                      ),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: fbDarkPrimary,
                      ),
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