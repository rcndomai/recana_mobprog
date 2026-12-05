import 'package:recana_mobprog/widgets/post_card.dart';
import 'package:flutter/widgets.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Fiona Mai Recaña',
          profileImage: 'assets/icons/newdp.jpg',
          postContent: 'pa send napo size ng damit ng mga inaanak ko para mabilhan kona sila ng siomai',
          date: '10 minutes ago',
          numOfLikes: 67,
          hasImage: false,
        ),
        PostCard(
          userName: 'Third year curse',
          profileImage: 'assets/icons/ewan.jpg',
          postContent: 'ah eh ah eh',
          date: '3 minutes ago',
          numOfLikes: 18,
          hasImage: true,
          postImage: 'assets/images/capstone.jpg',
        ),        
        PostCard(
          userName: 'Bulldogs Sports Zone',
          profileImage: 'assets/icons/buszdp.jpg',
          postContent:
          '𝟭𝟬/𝟭𝟬 𝗪𝗢𝗨𝗟𝗗 𝗧𝗥𝗜𝗕𝗘 𝗔𝗚𝗔𝗜𝗡! 🏆\n\n'
          '“𝘔𝘺 𝘧𝘢𝘵𝘩𝘦𝘳 𝘩𝘶𝘯𝘵𝘦𝘥 𝘵𝘩𝘪𝘴 𝘧𝘰𝘳𝘦𝘴𝘵 𝘣𝘦𝘧𝘰𝘳𝘦 𝘮𝘦.” And so did the Tribe. Through nine historic conquests, the NU Pep Squad has made their forest their own. The name is NU Pep Squad, and this time, they return as 10-time UAAP Cheerdance Competition champions!\n\n'
          'The hunt may be passed down, but the legacy only grows. A historic tenth title and a third consecutive crown for the Tribe. Congratulations, Bulldogs! 💛💙\n\n'
          '#NUTribe\n'
          '#NUPepSquad\n'
          '#UAAP89CDC\n'
          '#UAAPSeason89\n'
          '#ForEveryoneUAAP\n'
          '#BulldogsSportsZone\n',

          date: 'November 21',
          numOfLikes: 1167,
          hasImage: true,
          postImage: 'assets/images/cdc.jpg',
        ),
        PostCard(
          userName: 'Mai Rodil',
          profileImage: 'assets/icons/default.jpg',
          postContent: 'mwrry christmasf aksla kp ba tayp hanfgang dulp',

          date: 'about an hour ago',
          numOfLikes: 1,
          hasImage: false,

        ),
        PostCard(
          userName: 'Hezekiah Magalona',
          profileImage: 'assets/icons/hez.jpg',
          postContent: 'anong nonchalant aq wla tlga akong pakealam',

          date: '8 hours ago',
          numOfLikes: 3,
          hasImage: false,

        ),
        PostCard(
          userName: 'Stephanie Nicole Suelto',
          profileImage: 'assets/icons/steph.jpg',
          postContent: 'yung lalagyan na raw nila ng tax ang kape, kaya naghanap ka na lang ng bagong pampagising #satire',

          date: 'a day ago',
          numOfLikes: 9,
          hasImage: true,
          postImage: 'assets/images/stephpampagising.jpg',
        ),
        PostCard(
          userName: 'I miss you so much my love grabe na pangungulila ko sayo',
          profileImage: 'assets/icons/transpo.jpg',
          postContent: '2026 Panghe-ritage Sites: Same smell, different year',

          date: '7 hours ago',
          numOfLikes: 4610,
          hasImage: true,
          postImage: 'assets/images/panghe.jpg',
        ),
        PostCard(
          userName: 'Junjun Salarzon',
          profileImage: 'assets/icons/junjun.jpg',
          postContent: 'ang lungkot prng gusto ko mag yosi kahit di ako marunong',

          date: '14 hours ago',
          numOfLikes: 32,
          hasImage: false,
        ),
        PostCard(
          userName: 'NU College of Computing & Information Technologies Student Council',
          profileImage: 'assets/icons/ccitdp.jpg',
          postContent: 'PoCCITibo sa bawat aksyon, kasangga sa lahat ng CCITwasyon. 📀\n\n'
          'Kilalanin ang mga kandidato ng Partidong S1NAG para sa College of Computing and Information Technologies Student Council (CCITSC). Sila ang mga lider-estudyanteng magkakaisa sa hangaring maghatid ng serbisyong tapat, bukas, at nakatuon sa tunay na pangangailangan ng kanilang mga kapwa-mag-aaral.\n\n'
          'Kasama nila, sama-sama nating paliliwanagin ang landas tungo sa isang mas maunlad at nagkakaisang unibersidad. Halina’t samahan ang kilusang handang magbigay-liwanag para sa bawat Nasyunalyan. ✊\n\n'
          '#L1wanagNgProgresibongBukas\n'
          '#PartidongS1NAG\n'
          '#LeadNationalian\n'
          '#BallotDecides\n'
          '#RiseElectionalian \n',

          date: 'March 17',
          numOfLikes: 76,
          hasImage: true,
          postImage: 'assets/images/s1nag.jpg',

        ),
        PostCard(
          userName: 'Jai Sena',
          profileImage: 'assets/icons/jaisena.jpg',
          postContent: 'DDS ako ever since, pero kagabi napanaginipan ko si tatay digong. lumapit siya sakin habang may dramatic background music tapos sabi niya, “anak, iboto mo si madam leni sa 2028, siya ang tunay na pinagkakatiwalaan ko bilang dati kong vp.” pagkagising ko, basa unan ko sa luha. this is the sign. 💚🥺🥹#DuterteForLeni',

          date: '2 days ago',
          numOfLikes: 65312,
          hasImage: false,
        ),
      ],
    );
  }
}