import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:recana_mobprog/constant.dart';
import 'package:recana_mobprog/widgets/custom_button.dart';
import 'package:recana_mobprog/widgets/custom_text.dart';
import 'package:recana_mobprog/widgets/post_card.dart';
import 'package:recana_mobprog/widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://github.com/rcndomai/recana_mobprog/blob/86b1e41a8fa14e89cd1b616d9668a09e7e413761/assets/images/dancegroup.jpg?raw=true',
                        ), // NetworkImage
                        fit: BoxFit.cover,
                      ), // DecorationImage
                    ), // BoxDecoration
                  ), // Container
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[300],
                          child: CircleAvatar(
                            radius: 45,
                            backgroundImage: NetworkImage(
                              'https://github.com/rcndomai/recana_mobprog/blob/c3db81ef98a26b8324716d794785c53d3e2b43cb/assets/icons/newdp.jpg?raw=true',
                            ), // NetworkImage
                          ), 
                        ),// CircleAvatar
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ), // Icon
                          ), // CircleAvatar
                        ), // Positioned
                      ],
                    ), // Stack
                  ), // Positioned
                ],
              ), // Stack
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ), // EdgeInsets.symmetric
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: 'Fiona Mai Recaña',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ), // CustomText
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '2.6K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ), // Icon
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '67',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ), // CustomText
                      ],
                    ), // Row
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            // Handle follow button press
                          },
                        ), // CustomButton
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            // Handle message button press
                          },
                          buttonType: 'outlined',
                        ), // CustomButton
                      ],
                    ), // Row
                  ],
                ), // Column
              ), // Padding
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ), // CustomText
                  ), // Tab
                ],
              ), // TabBar
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ), // SizedBox
            ],
          ), // Column
        ), // SingleChildScrollView
      ), // Container
    ); // DefaultTabController
  }
Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Fiona Mai Recaña',
          postContent: 'nag shave na ako para hindi niyo na sabihin na bulbulin na, namamasko pa.',
          date: 'Today at 9:07 PM',
          numOfLikes: 13,
          profileImage: 'assets/icons/newdp.jpg',
        ), // PostCard
        PostCard(
          userName: 'Fiona Mai Recaña',
          postContent: '#AcademicFreezeNow',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 2,
          profileImage: 'assets/icons/newdp.jpg',
        ), // PostCard
        PostCard(
          userName: 'Fiona Mai Recaña',
          postContent: 'gus2 q n magbakasyon huhurks',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 17,
          profileImage: 'assets/icons/newdp.jpg',
        ), // PostCard
      ],
    ); // Column
  }
  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Education',
          post: "National University",
          description: "3rd Year - BS Information Technology",
          avatarImage: 'https://api.dicebear.com/11.x/skyline/png?facadeProbability=100&towerVariant=slab,slope,pitch,chamfer,curve,notch,step,setback,dome&inkColor=0e6f81,a65900&backgroundColor=f8b601&seed=Felix',
          profileImage: 'assets/icons/newdp.jpg',
        ),
        CustomInfo(
          name: 'Organization',
          post: "CCIT Student Council A.Y 2026-2027",
          description: "3rd Year Batch Representative",
          avatarImage: 'https://api.dicebear.com/11.x/skyline/png?inkColor=0e6f81,9c4e00&backgroundColor=f8b601&seed=Felix',
          profileImage: 'assets/icons/newdp.jpg',
        ),
      ],
    );
  }
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(8),
          color: Color.fromARGB(255, 248, 149, 1),
          child: Image.network(
          'https://scontent.fmnl25-1.fna.fbcdn.net/v/t39.99422-6/933165833_2365865377590147_446215969098041481_n.png?stp=dst-jpg_tt6&cstp=mx1091x808&ctp=s1091x808&_nc_cat=101&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeEu419aA0u3R4efu2oxoGY0_gZAqvTRlc_-BkCq9NGVzzgRMMc0xvyas7DNqUBXdbWXkMjt2ILSitL2nuofHUAg&_nc_ohc=xA1yS4BHEBUQ7kNvwGfpnjp&_nc_oc=AdpQPJj62Ro6RrsN915aAPEfHxulK0cBM6Zr6PPGyuek7Ghd0d1DDO7D99DaDXMZxq5JYAmAg3rblXJnEPzsID6_&_nc_zt=14&_nc_ht=scontent.fmnl25-1.fna&_nc_gid=kBXxshmhO4TDCLTGDqRTZw&_nc_ss=7b3a8&oh=00_AQWWJ12bFtdrkXZ9CfXPP8FSfIQmsIqdhulQdES6bNgD4w&oe=6B1A7C47',
          fit: BoxFit.cover,
          ), // Image.network
        ),
        Container(
          padding: const EdgeInsets.all(8),
          color: Color.fromARGB(255, 248, 149, 1),
          child: Image.network(
            'https://scontent.fmnl40-2.fna.fbcdn.net/v/t39.30808-6/610694874_804233569326450_5738548904486504143_n.jpg?stp=dst-jpg_tt6&cstp=mx1440x1080&ctp=s1440x1080&_nc_cat=103&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeH6cHBGc23Zht7b_QfWr3Jq80KTFhCQ5rDzQpMWEJDmsHNg8M-OHVHHdHww5PINa_psBpgTikittp5OFqVVumke&_nc_ohc=EJXiE00eABcQ7kNvwE6ec-Z&_nc_oc=AdpWDkuNW8t8OMD2jWhvo80ZWhlEF6-IDaf2U782mnKqrM1ZTubNDArTlUgtBIMXNE2lL5hEr8vNMKsfeUIbncxS&_nc_zt=23&_nc_ht=scontent.fmnl40-2.fna&_nc_gid=IdkINFA3AKxn724Txo8E5g&_nc_ss=7b3a8&oh=00_AQUhHVRd-duy01iM-s5FJrXZ5dNzj9IUETK6o_FvLLbcDg&oe=6B1A6148',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Color.fromARGB(255, 248, 149, 1),
          child: Image.network(
            'https://github.com/rcndomai/recana_mobprog/blob/86b1e41a8fa14e89cd1b616d9668a09e7e413761/assets/images/dancegroup.jpg?raw=true',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Color.fromARGB(255, 248, 149, 1),
          child: Image.network(
            'https://github.com/rcndomai/recana_mobprog/blob/c3db81ef98a26b8324716d794785c53d3e2b43cb/assets/icons/newdp.jpg?raw=true',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
      ], // <Widget>[]
    ); // GridView.count
  }
} 


