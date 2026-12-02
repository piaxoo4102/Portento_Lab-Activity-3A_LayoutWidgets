import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portento_mobprog/constants.dart';
import 'package:portento_mobprog/widgets/custom_buttons.dart';
import 'package:portento_mobprog/widgets/custom_info.dart';
import 'package:portento_mobprog/widgets/custom_text.dart';
import 'package:portento_mobprog/widgets/post_card.dart';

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
      child: ColoredBox(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: ScreenUtil().setHeight(170),
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/profile_cover.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => ColoredBox(
                      color: Colors.grey.shade300,
                      child: const Center(child: Icon(Icons.image_outlined)),
                    ),
                  ),
                ),
                Positioned(
                  left: ScreenUtil().setWidth(20),
                  bottom: -ScreenUtil().setWidth(34),
                  child: CircleAvatar(
                    radius: ScreenUtil().setWidth(34),
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: ScreenUtil().setWidth(31),
                      backgroundImage: const AssetImage(
                        'assets/images/profile_avatar.png',
                      ),
                      child: const SizedBox.shrink(),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(42)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Pia Gianne Portento',
                    fontSize: ScreenUtil().setSp(18),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(4)),
                  Row(
                    children: [
                      CustomText(
                        text: '1M Followers',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade700,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: ScreenUtil().setWidth(6),
                        ),
                        child: Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(4),
                          color: Colors.grey,
                        ),
                      ),
                      CustomText(
                        text: '1 Following',
                        fontSize: ScreenUtil().setSp(12),
                        color: Colors.grey.shade700,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(8)),
                  Row(
                    children: [
                      CustomButton(
                        buttonName: 'Follow',
                        buttonType: 'elevated',
                        onPressed: () {},
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonName: 'Message',
                        buttonType: 'outlined',
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            TabBar(
              indicatorColor: fbDarkPrimary,
              labelColor: fbDarkPrimary,
              tabs: [
                Tab(
                  child: CustomText(
                    text: 'Posts',
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'About',
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'Photos',
                    fontSize: ScreenUtil().setSp(14),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            Expanded(
              child: TabBarView(children: [_posts(), _about(), _photos()]),
            ),
          ],
        ),
      ),
    ); // DefaultTabController
  }

  Widget _posts() {
    return ListView(
      children: [
        NewsfeedCard(
          userName: 'Pia Gianne Portento',
          postContent:
              'It\'s a wrap! Thank you for all the support and love! #Grateful #NewBeginnings',
          date: '1h',
          numOfLikes: 1,
          profileImage: 'assets/images/profile_avatar.png',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      children: [
        NotificationWidget(
          name: 'Works at ABS-CBN',
          post: 'Actress and Singer',
          description:
              'Pia Gianne Portento is a talented actress and singer known for her captivating performances and melodious voice. She has made a significant impact in the entertainment industry with her versatile acting skills and chart-topping music.',
        ), // NotificationWidget
        NotificationWidget(
          name: 'Education',
          post: 'Bachelor of Science in Information Technology',
          description: 'Studied at National University',
        ), // NotificationWidget
        NotificationWidget(
          name: 'Hobbies',
          post: 'Baking, Traveling, Photography',
          description:
              'Passionate about exploring new places, capturing moments through photography, and experimenting with baking delicious treats.',
        ), // NotificationWidget
      ],
    ); // Column
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network(
          'https://picsum.photos/seed/photo1/200/300',
          fit: BoxFit.cover,
        ), // Image.network
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network(
            'https://picsum.photos/seed/photo2/200/300',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[200],
          child: Image.network(
            'https://picsum.photos/seed/photo3/200/300',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[300],
          child: Image.network(
            'https://picsum.photos/seed/photo4/200/300',
            fit: BoxFit.cover,
          ), // Image.network
        ), // Container
      ], // <Widget>[]
    ); // GridView.count
  }
}
