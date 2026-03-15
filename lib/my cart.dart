import 'package:flutter/material.dart';

class my_cart extends StatefulWidget {
  const my_cart({super.key});

  @override
  State<my_cart> createState() => _my_cartState();
}

class _my_cartState extends State<my_cart> {
  int count1 = 2;
  int count2 = 1;
  late double price1 = 20.99;
  late double price2 = 14.99;

  void increase1() {
    setState(() {
      count1++;
    });
  }

  void decrease1() {
    setState(() {
      if (count1 > 1) {
        count1--;
      }
    });
  }

  void increase2() {
    setState(() {
      count2++;
    });
  }

  void decrease2() {
    setState(() {
      if (count2 > 1) {
        count2--;
      }
    });
  }

  double get subTotal => price1 * count1 + price2 * count2;
  double get total => subTotal + 30;
  int selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          "My Cart",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, wordSpacing: 2),
        ),
        centerTitle: true,
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, "notification");
                },
                icon:  Icon(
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
            Container(
              padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              width: double.infinity,
              decoration:  BoxDecoration(
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Image.asset(
                    "assets/Images/right.png",
                    width: 80,
                    height: 100,
                    fit: .contain,
                  ),
                   SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Regular Fit Slogan",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.delete,
                                color: Colors.red,
                                size: 20,
                              ),
                              padding: EdgeInsets.zero,
                             ),
                          ],
                        ),
                         SizedBox(height: 15),
                        Row(
                          children: [
                            Text(
                              "\$20.99",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
                            ),
                            Spacer(),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: decrease1,
                                  icon: Icon(Icons.remove, size: 20),
                                  padding: EdgeInsets.zero,
                                 ),
                                Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    "$count1",
                                    style:  TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: increase1,
                                  icon:  Icon(Icons.add, size: 20),
                                  padding: EdgeInsets.zero,
                                 ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              width: double.infinity,
              decoration:  BoxDecoration(
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Image.asset(
                    "assets/Images/where.png",
                    width: 80,
                    height: 100,
                    fit: BoxFit.contain,
                  ),
                   SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                   Text(
                              "Where Are You",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
                            ),
                   Spacer(),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.delete,
                                color: Colors.red,
                                size: 20,
                              ),
                              padding: EdgeInsets.zero,
                             ),
                          ],
                        ),
                          SizedBox(height: 15),
                        Row(
                          children: [
                              Text(
                              "\$27.12",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
                            ),
                              Spacer(),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: decrease2,
                                  icon:  Icon(Icons.remove, size: 20),
                                  padding: EdgeInsets.zero,
                                 ),
                                Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text(
                                    "$count2",
                                    style:  TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: increase2,
                                  icon:   Icon(Icons.add, size: 20),
                                  padding: EdgeInsets.zero,
                                 ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
             SizedBox(height: 40),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Sub_total",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey.shade500),
                  ),
                   Spacer(),
                  Text(
                    "\$${subTotal.toStringAsFixed(2)}",
                    style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ],
              ),
            ),SizedBox(height: 15),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "VAT(%)",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey.shade500),
                  ),
                  Spacer(),
                  Text(
                    "\$0.00",
                    style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.black),
                  ),
                ],
              ),
            ),
             SizedBox(height: 15),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                   Text(
                    "Shipping Fee",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey.shade500,wordSpacing: 2),
                  ),
                   Spacer(),
                  Text(
                    "\$30",
                    style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.black),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12,),
 Text("_______________________________________________________",style: TextStyle(color: Colors.grey.shade500,fontSize: 16), ),
            SizedBox(height: 15),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Total",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black,),
                  ),
                  Spacer(),
                  Text(
                    "\$${total.toStringAsFixed(2)}",
                    style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.black),
                  ),
                ],
              ),
            ),

       SizedBox(height: 30),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
      SizedBox(
        width: 350,
        height: 50,

        child: MaterialButton(onPressed:(){
         },
          color: Colors.black,
          shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))   ,
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text("Go to Checkout  ",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: .bold,), ),
            SizedBox(width: 5,),
          Icon(Icons.arrow_forward,color: Colors.white,size: 16, ),          ]),

          ))
          ],
        ),
     ] ),),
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
              unselectedLabelStyle: TextStyle(color: Colors.grey.shade300,fontSize: 16,fontWeight: .bold),
              showUnselectedLabels: true,
              items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
      BottomNavigationBarItem(icon: Icon(Icons.category), label: "Category"),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
    ]));
  }
}
