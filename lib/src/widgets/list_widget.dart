import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:onepiece_list_2/src/pages/detail_page.dart';

class ListCharacters extends StatefulWidget {
  const ListCharacters({super.key});

  @override
  State<ListCharacters> createState() => _ListCharactersState();
}

class _ListCharactersState extends State<ListCharacters> {
  double widthScreen = 0;
  final titleStyleText = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  @override
  Widget build(BuildContext context) {
    widthScreen = MediaQuery.of(context).size.width - 50;
    return Expanded(
      child: ListView(
        padding: const EdgeInsets.all(25.0),
        children: [
          Text(
            "Portadas",
            style: titleStyleText,
          ),
          const SizedBox(
            height: 15,
          ),
          Row(
            children: [
              blockCovers("p1.jpg", "titulo: ", "2018"),
              SizedBox(
                width: widthScreen * 0.03,
              ),
              blockCovers("p2.jpg", "titulo: ", "2019"),
              SizedBox(
                width: widthScreen * 0.03,
              ),
              blockCovers("p3.jpg", "titulo: ", "2020")
            ],
          ),
          const Divider(
            thickness: 1,
            color: Color.fromARGB(255, 62, 62, 62),
          ),
          const SizedBox(
            height: 20,
          ),
          blockCharacters("Brook", 0xff4913C4, "o1"),
          blockCharacters("Luffy", 0xffF82A2D, "o2"),
          blockCharacters("Portgas D. Ace", 0xffFFCB28, "o3"),
          blockCharacters("Boa Hancock", 0xffFE4649, "o4"),
          blockCharacters("Boa Hancock", 0xffDF1C6A, "o5"),
          blockCharacters("Roronoa Zoro", 0xff21E295, "o6"),
        ],
      ),
    );
  }

  Widget blockCharacters(String name, int color, String image) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          CupertinoPageRoute(
            builder: (BuildContext context) => DetailPage(
              color: color,
              image: "assets/$image.png",
              name: name,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: const Color.fromARGB(66, 43, 43, 43),
        ),
        height: 65,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Color(color),
                        blurRadius: 8,
                        offset: const Offset(0, 5),
                        spreadRadius: 0.0,
                        blurStyle: BlurStyle.normal,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Hero(
                    tag: color,
                    child: Image.asset("assets/$image.png"),
                  ),
                ),
                const SizedBox(
                  width: 12,
                ),
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () {}, 
              icon: const Icon(
                Icons.more_vert_rounded, 
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget blockCovers(String image, String title, String subtitle) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.asset(
            "assets/$image",
            width: widthScreen * 0.31,
            height: 110,
            fit: BoxFit.cover
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        RichText(
          text: TextSpan(
            text: title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
            children: [
              TextSpan(
                text: subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w300,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}