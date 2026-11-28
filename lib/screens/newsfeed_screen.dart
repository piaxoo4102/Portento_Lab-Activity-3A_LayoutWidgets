import 'package:material_ui/material_ui.dart';
import 'package:portento_mobprog/widgets/newsfeed_card.dart';
class NewsfeedScreen extends StatelessWidget {
 const NewsfeedScreen({super.key});
 @override
 Widget build(BuildContext context) {
   return ListView(
     children: const [
       NewsfeedCard(
         userName: 'Steve Rogers',
         profileImage: 'assets/images/captain.jpg',
         commentAvatar: 'assets/images/captain.jpg',
         postContent: 'I can do this all day! #AvengersAssemble',
         date: 'November 25, 2026',
         numOfLikes: 100,
       ),
       NewsfeedCard(
         userName: 'Tony Stark',
         profileImage: 'assets/images/champion-iron-man-infinity-war.webp',
         commentAvatar: 'assets/images/champion-iron-man-infinity-war.webp',
         postContent: 'I am Iron Man. #GeniusBillionaire',
         date: 'November 24, 2026',
         numOfLikes: 3000,
         postImage: 'assets/images/champion-iron-man-infinity-war.webp',
       ),
       NewsfeedCard(
         userName: 'Natasha Romanoff',
         postContent: 'Keeping an eye on things.',
         date: 'November 23, 2026',
         numOfLikes: 250,
       ),
       NewsfeedCard(
         userName: 'Thor Odinson',
         postContent: 'Another glorious day!',
         date: 'November 22, 2026',
         numOfLikes: 500,
         postImage: 'assets/images/captain.jpg',
       ),
       NewsfeedCard(
         userName: 'Bruce Banner',
         postContent: 'Just trying to stay calm today.',
         date: 'November 21, 2026',
         numOfLikes: 180,
       ),
       NewsfeedCard(
         userName: 'Clint Barton',
         postContent: 'Practice makes perfect.',
         date: 'November 20, 2026',
         numOfLikes: 90,
       ),
       NewsfeedCard(
         userName: 'Peter Parker',
         postContent: 'Friendly neighborhood Spider-Man!',
         date: 'November 19, 2026',
         numOfLikes: 750,
       ),
       NewsfeedCard(
         userName: 'Wanda Maximoff',
         postContent: 'A little magic goes a long way.',
         date: 'November 18, 2026',
         numOfLikes: 420,
         postImage: 'assets/images/wanda.png',
       ),
       NewsfeedCard(
         userName: 'Stephen Strange',
         postContent: 'The multiverse is complicated.',
         date: 'November 17, 2026',
         numOfLikes: 680,
       ),
       NewsfeedCard(
         userName: 'T Challa',
         postContent: 'Wakanda Forever!',
         date: 'November 16, 2026',
         numOfLikes: 1200,
         postImage: 'assets/images/pc.webp',
       ),
     ],
   );
 }
}