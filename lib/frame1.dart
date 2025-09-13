import 'package:flutter/material.dart';

String img = 'assets/baka.jpg';
Color clr = Color.fromARGB(255, 74, 19, 15);

class Frame1 extends StatefulWidget {
  const Frame1({super.key});

  @override
  State<Frame1> createState() => _Frame1State();
}

class _Frame1State extends State<Frame1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        title: Text("Edit Profile", style: TextStyle(fontSize: 16)),
        actions: [
          Icon(Icons.remove_red_eye_outlined, size: 22),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              SizedBox(height: 10),

              GridView.builder(
                itemCount: 6,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                itemBuilder: (context, c) => GetmeImage(),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [for (int i = 0; i < 3; i++) GetmeImage()],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [for (int i = 0; i < 3; i++) GetmeImage()],
              ),

              SizedBox(height: 45),
              Row(
                children: [
                  Text(
                    "Your details",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      // color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Column(children: [for (int i = 0; i < 17; i++) GetmeRow()]),

              SizedBox(height: 30),

              GetmeQuiz(),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget GetmeImage() {
    return Stack(
      children: [
        Container(
          height: 100,
          width: 70,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(.3),
            borderRadius: BorderRadius.circular(8),
            // image: DecorationImage(image: ),
          ),
          child: Image.asset(img),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: GestureDetector(
            onTap: () {},
            child: Icon(Icons.cancel, size: 15, color: Colors.black),
          ),
        ),
      ],
    );
  }

  Widget GetmeRow() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: MaterialButton(
        onPressed: () {},
        padding: EdgeInsets.all(0),

        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.account_circle_outlined, size: 22),
                      SizedBox(width: 8),
                      Text("About me (Bio)", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  Icon(Icons.navigate_next, size: 25),
                ],
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Divider(
                height: 0.01,

                color: const Color.fromARGB(255, 195, 79, 70).withOpacity(0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget GetmeQuiz() {
    return Container(
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 74, 19, 15).withOpacity(0.2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color.fromARGB(255, 74, 19, 15).withOpacity(0.4),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 25),
          Center(
            child: Text(
              "Discover your Perfect Match",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),
          Stack(
            children: [
              Container(
                width: 250,
                child: Center(
                  child: Container(
                    width: 100,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.amberAccent,
                      backgroundImage: AssetImage(img),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                left: 40,

                child: CircleAvatar(
                  backgroundColor: Colors.blue,
                  radius: 30,
                  // backgroundImage: AssetImage(img),
                ),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                right: 40,

                child: CircleAvatar(
                  backgroundColor: Colors.black26,
                  radius: 30,
                  // backgroundImage: AssetImage(img),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          Container(
            margin: EdgeInsets.all(15),
            // height: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Color.fromARGB(255, 74, 19, 15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Center(
                child: Text(
                  "Take the qiz again",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
