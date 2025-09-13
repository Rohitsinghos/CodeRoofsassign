import 'package:flutter/material.dart';
import 'package:frames1/frame1.dart';

class Frame2 extends StatefulWidget {
  const Frame2({super.key});

  @override
  State<Frame2> createState() => _Frame2State();
}

int ok = 0;

class _Frame2State extends State<Frame2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 238, 237, 237),
        surfaceTintColor: const Color.fromARGB(255, 238, 237, 237),
        title: Text(
          "Blind Mixer",
          style: TextStyle(
            color: Colors.black,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Icon(Icons.lightbulb_circle_outlined, color: clr),
          SizedBox(width: 10),
          Icon(Icons.notifications_outlined, color: clr),
          SizedBox(width: 20),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 238, 237, 237),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30),
            Center(child: Container(child: Image.asset(img, height: 300))),
            SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 50.0),
              child: Divider(height: 0.3, color: clr.withOpacity(0.5)),
            ),
            SizedBox(height: 30),
            Center(
              child: Text(
                "Upcoming Blind Date",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
              ),
            ),
            Center(
              child: Text(
                'Let Mixer surprise you with a match.',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
            SizedBox(height: 15),
            Center(
              child: Container(
                // width: 200,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),

                  border: Border.all(width: 0.3, color: clr.withOpacity(0.3)),
                ),
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Icon(
                      Icons.date_range_outlined,
                      size: 15,
                      color: clr.withOpacity(0.5),
                    ),
                    Text(
                      "September 28 - 10 PM",
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 50.0),
              child: Divider(height: 0.3, color: clr.withOpacity(0.5)),
            ),
            SizedBox(height: 60),

            (false)
                ? SizedBox(height: 40)
                : Container(
                    height: 40,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Sign Up",
                          style: TextStyle(
                            color: clr.withOpacity(1),
                            fontSize: 14,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CircleAvatar(backgroundColor: clr, radius: 3),
                        ),
                        Text(
                          "Smart Match",
                          style: TextStyle(
                            color: clr.withOpacity(1),
                            fontSize: 14,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CircleAvatar(backgroundColor: clr, radius: 3),
                        ),
                        Text(
                          "Blind Date",
                          style: TextStyle(
                            color: clr.withOpacity(1),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

            SizedBox(height: 5),

            Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: (ok == 0) ? Colors.white : clr,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: clr, width: 0.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.format_align_left, size: 16, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    "Fill out the Form",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Frame1()));
              },
              child: Container(
                decoration: BoxDecoration(),
                child: Icon(
                  Icons.remove_red_eye_outlined,
                  color: clr.withOpacity(0.5),
                ),
              ),
            ),
            Icon(Icons.remove_red_eye_outlined, color: clr.withOpacity(0.5)),
            Icon(Icons.remove_red_eye_outlined, color: clr.withOpacity(0.5)),
            Icon(Icons.remove_red_eye_outlined, color: clr.withOpacity(0.5)),
            Icon(Icons.remove_red_eye_outlined, color: clr.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }
}
