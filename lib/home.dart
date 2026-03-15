import 'dart:math';

import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

class dataModel {
  final String image;
  final String title;
  final String price;

  dataModel({
    required this.image,
    required this.title,
    required this.price,
  });
}

class bestVendors {
  final String image;
  bestVendors({required this.image});

  void operator [](int other) {}
}

class authors {
  final String image;
  final String name;
  final String description;
  authors({
    required this.image,
    required this.name,
    required this.description,
  });
}

class repeat {
  final String image;
  final String dicount;
  repeat({
    required this.image,
    required this.dicount,
  });
}

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  List<dataModel> books = [
    dataModel(
      image: "assets/Images/Mask Group.png",
      title: "The Kite Runner",
      price: "\$14.99",
    ),
    dataModel(
      image: "assets/Images/Frame (1).png",
      title: "The Kite Runner",
      price: "\$20.90",
    ),
    dataModel(
      image: "assets/Images/Frame (2).png",
      title: "The Kite Runner",
      price: "\$14.99",
    ),
  ];
  List<bestVendors> best = [
    bestVendors(image: "assets/Images/Fram.png"),
    bestVendors(image: "assets/Images/rae.png"),
    bestVendors(image: "assets/Images/Frame (4).png"),
    bestVendors(image: "assets/Images/Frame (3).png"),
  ];

  List<authors> author = [
    authors(image: "assets/Images/author1.png", name: "John Freeman", description: "Writer"),
    authors(image: "assets/Images/Image (1).png", name: "Richard Perston", description: "Writer"),
    authors(image: "assets/Images/lastauthor.png", name: "Abraham verghese", description: "Novelist"),
  ];

  List<repeat> re = [
    repeat(image: "assets/Images/Image.png", dicount: "25%"),
    repeat(image: "assets/Images/Frame (1).png", dicount: "35%"),
    repeat(image: "assets/Images/The good.png", dicount: "10%"),
  ];

  int selectedIndex = 0;
  final PageController _controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
        ),
        centerTitle: true,
        leading: Icon(Icons.search),
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, "notification");
                },
                icon: Icon(
                  Icons.notifications_outlined,
                  color: Colors.black,
                ),
              ),
              Positioned(
                right: 15,
                top: 15,
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            SizedBox(
              height: 170,
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemCount: re.length,
                itemBuilder: (BuildContext context,  index) {
                  final container = re[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade600,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Special Offer",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.black),
                            ),
                            SizedBox(height: 3),
                            Text(
                              "Discount ${container.dicount}",
                              style: TextStyle(fontSize: 18, color: Colors.black),
                            ),
                            SizedBox(height: 10),
                            MaterialButton(
                              onPressed: () {},
                              color: Colors.deepPurple,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              minWidth: 70,
                              height: 30,
                              child: Text(
                                "Order Now",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Image.asset(
                          container.image,
                          width: 100,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: DotsIndicator(
                dotsCount: re.length,
                position: currentIndex.toDouble(),
                decorator: DotsDecorator(
                  size: Size.square(9.0),
                  activeSize: Size(18.0, 9.0),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text(
                    "Top of week",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  final book = books[index % books.length];
                  return Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ElevatedButton(
                        onPressed: () {
                             showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (context) {
                                return Container(
                                  padding: EdgeInsets.only(left: 20),
                                  height: 768,
                                  width: 375,
                                    child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                     Center(child:  Image.asset(
                                        book.image,
                                        width: 200,
                                        height: 250,
                                        fit: BoxFit.contain,
                                      ), ),
                                      SizedBox(height: 20),
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                         children: [
                                          Text(
                                            book.title,
                                            style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Spacer(),
                                          IconButton(
                                            onPressed: () {},
                                            icon: Image.asset(
                                              "assets/Images/Heart.png",
                                              width: 24,
                                              height: 24,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10),
                                      Image.asset(
                                        "assets/Images/Frame.png",
                                        width: 80,
                                        height: 24,
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(top: 10),
                                        width: 311,height: 70,
                                        child: Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra dignissim ac ac ac. Nibh et sed ac, eget malesuada.",style:
                                        TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Colors.grey ), ),
                                      ),
                                 SizedBox(height: 30,),
                                    Text( "Review",style: TextStyle(fontSize:20,fontWeight: FontWeight.bold ),),
                                    SizedBox(height: 5,),
                                      Row(children: [
                                         SizedBox(
                                     height: 50,width:100 ,
                                child:
                                     ListView.builder(
                                     itemCount: 4,
                                     scrollDirection: Axis.horizontal,
                                    itemBuilder:
                                     (context, index) {
                                return  Image.asset("assets/Images/Star.png",height:24, width:24,);
                                      }
                                    ),
                                  ),
                                   SizedBox(width:4,),
                                 Image.asset("assets/Images/Group.png",height:24, width:24,),
                                      SizedBox(width:4,),
                                  Text("(4.0)",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 18) , )
                                      ]),
                                SizedBox(height: 40,),
                                     Container(
                                       padding: EdgeInsets.zero,
                                      child:
                                          Row(

                                    children: [
                                MaterialButton(onPressed: (){},child:
                                Image.asset("assets/Images/Less.png",width:24 ,height: 24, ),

                                ),
                                SizedBox(width:1,),
                                   Text("1",style:TextStyle(fontWeight: FontWeight.bold,fontSize: 20) , ),
                                SizedBox(width:1,),
                                      MaterialButton(onPressed: (){},child:
                                Image.asset("assets/Images/Plus.png",height:24, width:24,color: Colors.deepPurple, ),
                                ),
                                        SizedBox(width:1,),
                                Text(books[index].price,style:TextStyle(fontWeight: FontWeight.bold,fontSize: 20) , ),
                                ]),),
                                 SizedBox(height: 40,),
                                Row(
                                     crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                       SizedBox(
                                    height: 50,
                                    width: 200,
                                child: MaterialButton(onPressed: (){
                                   Navigator.pushReplacementNamed(context,"Home");
                                         },color: Colors.deepPurple,
                                    shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(14)), child:Center(child: Text("Continue shopping ",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold,),) ),
                                        ),),
                                  SizedBox(width: 3,),
                                   SizedBox(
                                      height: 50,
                                     width: 100,
                                    child: MaterialButton(onPressed: (){
                                     Navigator.pushReplacementNamed(context,"my_cart");},color: Colors.grey.shade50,
                                shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(14)), child:Center(child: Text("view cart ",style: TextStyle(color: Colors.deepPurple,fontSize: 16,fontWeight: FontWeight.bold,),) ),


                                ))]),
                                ]) );
                              },
                            );
                          },
                          child: Container(
                            width: 120,
                            height: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage(book.image),
                                fit: .contain,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          book.title,
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          book.price,
                          style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text(
                    "Best Vendors",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 10),
                itemCount: 10000,
                itemBuilder: (context, index) {
                  final bes = best[index % best.length];

                  return Container(
                    margin: EdgeInsets.all(8),
                    width: 70,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Image.asset(bes.image , width: 50, height: 50),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Text(
                    "Authors",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See All",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 3,),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 1000,
                itemBuilder: (context, index) {
                  final authorsData = author[index % author.length];

                  return Padding(
                    padding:  EdgeInsets.all(6),
                    child: Column(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          child: Image.asset(
                            authorsData.image,
                            width: 100,
                            height: 100,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          authorsData.name,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          authorsData.description,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),




          ])),


      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (val) {
          setState(() {
            selectedIndex = val;
          });
          if (selectedIndex == 0) {
            Navigator.pushReplacementNamed(context, "Home");
          } else if (selectedIndex == 1) {
            Navigator.pushReplacementNamed(context, "cattegory");
          } else if (selectedIndex == 2) {
            Navigator.pushReplacementNamed(context, "my_cart");
          } else if (selectedIndex == 3) {
            Navigator.pushReplacementNamed(context, "Profile");
          }
        },
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey.shade500,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: "Category"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
