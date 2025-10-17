import 'package:facebook_clone/components/card_component.dart';
import 'package:facebook_clone/components/custom_status.dart';
import 'package:facebook_clone/components/navigation_icons.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;

  final List<Map<String, dynamic>> posts = [
    {
      "profileImage": "assets/images/profile1.jpg",
      "title": "Ali Khan",
      "subTitle": "2h ago",
      "desc": "Enjoying the beautiful weather today",
      "mainImage": "assets/images/image_1.jpg",
    },
    {
      "profileImage": "assets/images/profile3.jpg",
    "title": "Ali Ahmed",
    "subTitle": "UI Designer",
    "mainImage": "assets/images/image2.jpg",
    },
     {
    "profileImage": "assets/images/profile3.jpg",
    "title": "Hassan Raza",
    "subTitle": "1 day ago",
    "desc": "Great moments with my college friends",
    "mainImage": "assets/images/image3.jpg",
  },
   {
    "profileImage": "assets/images/profile4.jpg",
    "title": "Saad Mughal",
    "subTitle": "5h ago",
    "desc": "Had an amazing dinner with family ",
    "mainImage": "assets/images/image4.jpg",
  },
  {
    "profileImage": "assets/images/profile5.jpg",
    "title": "Usman Tariq",
    "subTitle": "5h ago",
    "desc": "Exploring the hills ",
    "mainImage": "assets/images/image5.jpg",
  },
   {
    "profileImage": "assets/images/profile6.jpg",
    "title": "Hamza Butt",
    "subTitle": "1 day ago",
    "desc": "Chilling with friends",
    "mainImage": "assets/images/image6.jpg",
  },
  {
    "profileImage": "assets/images/profile7.jpg",
    "title": "Zain Ul Abidin",
    "subTitle": "2 days ago",
    "desc": "Weekend workout session ",
    "mainImage": "assets/images/image7.jpg",
  },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /////// first section////////
      /////// App Bar ///////////
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "facebook",
          style: TextStyle(
            fontSize: 40,
            color: Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Icon(Icons.add_circle_rounded, size: 28,color: Colors.white,),
          SizedBox(width: 15),
          Icon(Icons.search, size: 28,color: Colors.white),

          SizedBox(width: 15),
         Stack(
  children: [
    Icon(
      Icons.message_outlined,
      size: 30,
      color: Colors.white,
    ),

    Positioned(
      left: 15, 
      bottom: 15,

      child: Container(
        height: 16,
        width: 16,
        decoration: BoxDecoration(
          color: Colors.red,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            '3', 
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  ],
)
,

          SizedBox(width: 15),
        ],
      ),
      backgroundColor: Colors.black,

      //////////   body ////////
      /////// second section////////
      ///
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.black,
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomNavigationIcon(
                    icons: Icons.home,
                    iconsColor: selected == 0 ? Colors.blue : Colors.white,
                    isSelected: selected == 0,
                    onTap: () => setState(() => selected = 0),
                  ),
                  CustomNavigationIcon(
                    icons: Icons.ondemand_video,
                    iconsColor: selected == 1 ? Colors.blue : Colors.white,
                    isSelected: selected == 1,

                    onTap: () => setState(() => selected = 1),
                  ),
                  CustomNavigationIcon(
                    icons: Icons.storefront,
                    iconsColor: selected == 2 ? Colors.blue : Colors.white,
                    isSelected: selected == 2,

                    onTap: () => setState(() => selected = 2),
                  ),
                  CustomNavigationIcon(
                    icons: Icons.group,
                    iconsColor: selected == 3 ? Colors.blue : Colors.white,
                    isSelected: selected == 3,

                    onTap: () => setState(() => selected = 3),
                  ),
                  CustomNavigationIcon(
                    icons: Icons.notifications,
                    iconsColor: selected == 4 ? Colors.blue : Colors.white,
                    isSelected: selected == 4,

                    onTap: () => setState(() => selected = 4),
                  ),
                  CustomNavigationIcon(
                    icons: Icons.menu,
                    iconsColor: selected == 5 ? Colors.blue : Colors.white,
                    isSelected: selected == 5,

                    onTap: () => setState(() => selected = 5),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),

            ////////// Circle Avatar + text field////////////
            /////// thirs section///////////
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage("assets/images/MyImage.jpg"),
                  ),
                ),
                SizedBox(width: 15),
                Container(
                  height: 40,
                  width: 280,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "What's on your mind?",
                      hintStyle: TextStyle(fontSize: 16),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 3,
                      ),
                      filled: true,

                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide(color: Colors.black),
                      ),
                    ),
                  ),
                ),
                CustomNavigationIcon(
                  icons: Icons.photo_library,
                  iconsSize: 30,
                  iconsColor: Colors.green,
                ),
              ],
            ),
           Divider(color: Colors.grey, thickness: 3),

            SizedBox(height: 15),

            /////////// Status bar////////////////
            /////// fourth section///////////
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(18)),
                      child: Container(
                        height: 230,
                        width: 125,
                        color: const Color.fromARGB(255, 63, 61, 61),

                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset(
                                  "assets/images/MyImage.jpg",
                                  height: 150,
                                  width: 125,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),

                            Positioned(
                              bottom: 60,
                              left: 40,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.blue,
                                child: Icon(
                                  Icons.add,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 7,
                              child: Text(
                                "Create story",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  // fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.qM8NOVuRx6fQ6aZHqDl8bAHaLH?w=125&h=187&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Maaz",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.rxNk5ppD_5nQDIayEY6kMQHaDp?w=333&h=172&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.GdpO_RzkMj3T-Ec2DeF-SgHaE8?w=305&h=203&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Soban",
                      backgroudImage:
                          "https://th.bing.com/th?q=Country+View+Golf+Course+Breakfast&w=120&h=120&c=1&rs=1&qlt=70&o=7&cb=1&pid=InlineBlock&rm=3&mkt=en-WW&cc=PK&setlang=en&adlt=moderate&t=1&mw=247",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIF.vkEmnGVANFG2nqC8mSnxEA?w=279&h=203&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Abdul Moiz",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.MskeK14opdvEmdplQSIgdAHaLH?w=180&h=240&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th?q=Profile+Pictures+for+Discord&w=120&h=120&c=1&rs=1&qlt=70&o=7&cb=1&pid=InlineBlock&rm=3&mkt=en-WW&cc=PK&setlang=en&adlt=moderate&t=1&mw=247",
                      profileName: "Abdul Salam",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.ldjLo1qVQoTpKHf_XmtHtwHaFj?w=218&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.xrZIEhpJrAdGTbuBh8JHOQHaJy?w=157&h=207&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Arsalan",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.Y891o4ZGXndj0KAJ4exERwHaEz?w=280&h=182&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.d2ZoX4i4zQT0f85R7ZBSaQHaLG?w=138&h=207&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Muhammad Ahmed",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.8fo3ZzVAaroeBafcFvB4OgHaDq?w=292&h=173&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.Sko8CQSOZhYy3u_kQB6J3QHaHa?w=185&h=185&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Mohib Makla",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.xlV7Fb00DC_wfQxTKQD_mAHaFC?w=285&h=194&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIF.3ZUR5hRTc3GZO61oBCUrSg?w=211&h=185&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Saad Mughal",
                      backgroudImage:
                          "https://th.bing.com/th?q=Ford+Raptor+Matt+Black&w=120&h=120&c=1&rs=1&qlt=70&o=7&cb=1&pid=InlineBlock&rm=3&mkt=en-WW&cc=PK&setlang=en&adlt=moderate&t=1&mw=247",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.tR1ox7BErPwU9V5i4kzOSwHaLH?w=116&h=199&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Sudais Army",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.EQq5wNE7IKVGFbscQPZ_rQHaGl?w=219&h=193&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                    SizedBox(width: 6),
                    CustomStatus(
                      profileImage:
                          "https://th.bing.com/th/id/OIP.jbyI9miOcfPzKBo_mY9vzwHaE7?w=254&h=199&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                      profileName: "Rehman Jutt",
                      backgroudImage:
                          "https://th.bing.com/th/id/OIP.aaA8TiNvxnvrZbTZXkGW0AHaI6?w=129&h=180&c=7&r=0&o=7&cb=12&pid=1.7&rm=3",
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
          
            Column(
              children: posts.map((post) {
                return CardComponent(
                  profileImage: post["profileImage"],
                  title: post["title"],
                  subTitle: post["subTitle"],
                  desc: post["desc"],
                  mainImage: post["mainImage"],
                );
              }).toList()
            ),
          ],
        ),
      ),
    );
  }
}
