import 'package:flutter/material.dart';

class CardComponent extends StatelessWidget {
  final String profileImage;
  final String title;
  final String subTitle;
  final String? desc;
  final String mainImage;
  final Icon? like;
  final Icon? favo;
  final String? likeText;
  final String? commentText;
  final String? viewText;

  const CardComponent({
    super.key,
    required this.profileImage,
    required this.title,
    required this.subTitle,
    this.desc,
    required this.mainImage,
    this.like,
    this.favo,
    this.likeText,
    this.commentText,
    this.viewText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
    
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey, width: 3),
        ),
      ),
      
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(radius: 25, backgroundImage: AssetImage(profileImage),),

            title: Text(
              title,
              style: TextStyle(color: Colors.white),
            ),
            subtitle: Text(
              subTitle,
              style: TextStyle(color: Colors.white),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.more_horiz, color: Colors.white),
                SizedBox(width: 10),
                Icon(Icons.close, color: Colors.white),
              ],
            ),
          ),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 22),
            child: Text(desc ?? '',
              
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
          SizedBox(height: 5),
          Image.asset(
            mainImage,
            height: 300,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 15),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.blue,
                          child: Icon(
                            Icons.thumb_up,
                            color: Colors.white,
                            size: 15,
                          ),
                        ),
                        CircleAvatar(
                          radius: 10,
                          backgroundColor: Colors.red,
                          child: Icon(
                            Icons.favorite,
                            color: Colors.white,
                            size: 15,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "4.3K",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "2.5k Comments",
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(width: 6),
                        Text(
                          "5.3k Views",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 15,
                    right: 15,
                    top: 25,
                    bottom: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.thumb_up_alt_outlined,
                            color: Colors.white,
                          ),
                          SizedBox(width: 4),
                          Text("Like", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.comment_outlined, color: Colors.white),
                          SizedBox(width: 4),

                          Text(
                            "Comment",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.share, color: Colors.white),
                          SizedBox(width: 4),

                          Text("Share", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
