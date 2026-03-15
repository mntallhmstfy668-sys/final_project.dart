import 'package:flutter/material.dart';

class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  int selectedIndex = 3;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile",style: TextStyle(fontWeight: .bold,fontSize: 20),),
        centerTitle: true,
      ),
      body:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Container(
             padding: EdgeInsets.all(24),
             width: 375,
             height: 100,
             decoration: BoxDecoration(
               color: Colors.white,
                borderRadius: BorderRadius.circular(14 )
           ),
        child: Row(
            children: [
              Image.asset("assets/Images/person.png",width: 48,height: 48, ),
              SizedBox(width: 8,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("John Doe",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),
                  SizedBox(height: 5,),
                  Text("(+1) 234 567 890",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.grey.shade500),),
                  ]),
                  Spacer(),
                  TextButton(
                        onPressed: () {
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            "logIn",
                                (route) => false,
                          );
                        },
                        child: Text(
                          "logout",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.red,
                          ),
                        ),
                      )
                    ],
                  ), ),
           Container(
             padding: EdgeInsets.all(20),
             width: 378,
             height: 72,
             child:
             Row( children: [
               Image.asset("assets/Images/Profile1.png",width: 40,height: 40, ),
               SizedBox(width: 5,),
               Text("My Account",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
               Spacer(),
               Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
             ] ),),

          Container(
            padding: EdgeInsets.all(20),
            width: 378,
            height: 72,
            child:
            Row( children: [
              Image.asset("assets/Images/location.png",width: 40,height: 40, ),
              SizedBox(width: 5,),
              Text("Address",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
              Spacer(),
              Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
            ] ),),
          Container(
            padding: EdgeInsets.all(20),
            width: 378,
            height: 72,
            child:
            Row( children: [
              Image.asset("assets/Images/offers.png",width: 40,height: 40, ),
              SizedBox(width: 5,),
              Text("Offers & Promos",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
              Spacer(),
              Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
            ] ),),
          Container(
            padding: EdgeInsets.all(20),
            width: 378,
            height: 72,
            child:
            Row( children: [
              Image.asset("assets/Images/Heart.png",width: 40,height: 40, ),
              SizedBox(width: 5,),
              Text("Your Favorites",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
              Spacer(),
              Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
            ] ),),
          Container(
            padding: EdgeInsets.all(20),
            width: 378,
            height: 72,
            child:
            Row( children: [
              Image.asset("assets/Images/history.png",width: 40,height: 40, ),
              SizedBox(width: 5,),
              Text("Order History",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
              Spacer(),
              Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
            ] ),),
          Container(
            padding: EdgeInsets.all(20),
            width: 378,
            height: 72,
            child:
            Row( children: [
              Image.asset("assets/Images/history.png",width: 40,height: 40, ),
              SizedBox(width: 5,),
              Text("Order History",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
              Spacer(),
              Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
            ] ),),
          Container(
            padding: EdgeInsets.all(20),
            width: 378,
            height: 72,
            child:
            Row( children: [
              Image.asset("assets/Images/Chat.png",width: 40,height: 40, ),
              SizedBox(width: 5,),
              Text("Order History",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.deepPurple),),
              Spacer(),
              Icon(Icons.arrow_forward_ios,size: 20,color: Colors.grey.shade500,),
            ] ),),



        ]
      ) ,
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

        ],
      ),

    );
  }
}
