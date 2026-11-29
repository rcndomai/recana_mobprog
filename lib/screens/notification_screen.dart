import 'package:material_ui/material_ui.dart';
import 'package:recana_mobprog/widgets/notification_widget.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NotificationWidget(
          description: 'Reacted on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Hezekiah Magalona',
          profileImage: 'assets/icons/hez.jpg',
        ),
        Divider(),
        NotificationWidget(
          description: 'shared Pareng Hayms post:',
          post: '"soafer linaw ng tubig dito guys"',
          name: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/steph.jpg',
        ),
        Divider(),
        NotificationWidget(
          description: 'Reacted on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Jacey Chen Aguirre',
          profileImage: 'assets/icons/jc.jpg',
        ),  
        Divider(),
        NotificationWidget(
          description: 'Reacted on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Ginziel Taguinod',
          profileImage: 'assets/icons/gin.jpg',
        ), 
        Divider(),
        NotificationWidget(
          description: 'commented on your post',
          post: '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Mai Rodil',
          profileImage: 'assets/icons/default.jpg',
        ),

    
        Divider(),
        NotificationWidget(
          description: 'Reacted on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Junjun Salarzon',
          profileImage: 'assets/icons/junjun.jpg',
        ),  
        Divider(),
        NotificationWidget(
          description: 'Reacted on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Jai Sena',
          profileImage: 'assets/icons/jaisena.jpg',
        ), 
        Divider(),
        NotificationWidget(
          description: 'Commented on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Jai Sena',
          profileImage: 'assets/icons/jaisena.jpg',
        ),  
        Divider(),
        NotificationWidget(
          description: 'Shared on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Jai Sena',
          profileImage: 'assets/icons/jaisena.jpg',
        ), 
        Divider(),
        NotificationWidget(
          description: 'Reacted on your post',
          post:
              '"pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai"',
          name: 'Chris Brown',
          profileImage: 'assets/icons/default.jpg',
        ),          
      ],
    );
  }
}
