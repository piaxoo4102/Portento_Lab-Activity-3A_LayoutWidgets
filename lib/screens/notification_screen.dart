import 'package:material_ui/material_ui.dart';
import 'package:portento_mobprog/widgets/notification_widget.dart';
class NotificationScreen extends StatelessWidget {
 const NotificationScreen({super.key});
 @override
 Widget build(BuildContext context) {
   final notifications = [
     ['Tony Stark', 'Iron Man', 'Liked your post.'],
     ['Steve Rogers', 'Captain America', 'Commented on your post.'],
     ['Natasha Romanoff', 'Black Widow', 'Mentioned you in a comment.'],
     ['Thor Odinson', 'Thor', 'Liked your photo.'],
     ['Bruce Banner', 'Hulk', 'Commented on your post.'],
     ['Clint Barton', 'Hawkeye', 'Shared your post.'],
     ['Peter Parker', 'Spider-Man', 'Liked your post.'],
     ['Wanda Maximoff', 'Scarlet Witch', 'Mentioned you.'],
     ['Vision', 'Avengers', 'Commented on your photo.'],
     ['Sam Wilson', 'Falcon', 'Liked your post.'],
     ['Bucky Barnes', 'Winter Soldier', 'Shared your post.'],
     ['Carol Danvers', 'Captain Marvel', 'Commented on your post.'],
     ['Scott Lang', 'Ant-Man', 'Liked your photo.'],
     ['Hope van Dyne', 'Wasp', 'Mentioned you in a post.'],
     ['Stephen Strange', 'Doctor Strange', 'Liked your post.'],
     ['T Challa', 'Black Panther', 'Commented on your photo.'],
     ['Shuri', 'Wakanda', 'Shared your post.'],
     ['Peter Quill', 'Star-Lord', 'Liked your post.'],
     ['Groot', 'Guardians of the Galaxy', 'Mentioned you.'],
     ['Rocket', 'Guardians of the Galaxy', 'Commented on your post.'],
   ];
   return ListView.builder(
     itemCount: notifications.length,
     itemBuilder: (context, index) {
       return NotificationWidget(
         name: notifications[index][0],
         post: notifications[index][1],
         description: notifications[index][2],
       );
     },
   );
 }
}