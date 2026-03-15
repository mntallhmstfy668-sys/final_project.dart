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

class cattegory extends StatefulWidget {
  const cattegory({super.key});

  @override
  State<cattegory> createState() => _cattegoryState();
}

class _cattegoryState extends State<cattegory> {
    @override
    List<dataModel> books = [
      dataModel(
        image: "assets/Images/davinc.png",
        title: "The Da Vinci Code",
        price: "\$19.99",
      ),
      dataModel(
        image: "assets/Images/carrie.png",
        title: "Carrie Fisher",
        price: "\$27.12",
      ),
      dataModel(
        image: "assets/Images/The good.png",
        title: "The Good Sister",
        price: "\$27.12",
      ),
      dataModel(
        image: "assets/Images/waiting.png",
        title: "The Waiting",
        price: "\$27.12",
      ),
dataModel(image:  "assets/Images/where.png",
    title:"Where Are You",
    price: "\$27.12",),
      dataModel(
        image: "assets/Images/right.png",
        title: "The Kite Runner",
        price: "\$27.12",
      ),
    ];
     int selectedIndex=1;
  Widget build(BuildContext context) {
     return  DefaultTabController(length: 5,
       child: Scaffold(
         appBar: AppBar(
           title: Text("Category",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),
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
                   icon: const Icon(
                     Icons.notifications_outlined,
                     color: Colors.black,
                   ),
                 ),

                 Positioned(
                   right:15,
                   top: 15,
                   child: CircleAvatar(
                     radius: 4,
                     backgroundColor: Colors.red,

                   ),
                 ),
               ],
             ),
           ],
           leading: Icon(Icons.search),
               bottom: TabBar(
              isScrollable: true,
           tabAlignment: TabAlignment.start,
              indicatorColor: Colors.black,
             tabs: [
                 Tab(text: "All",),
                Tab(text: "Novels",),
               Tab(text: "Self Love",),
               Tab(text: "Science",),
               Tab(text: "Romantic",),
             ],
           ),
         ),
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
         body:
        GridView.builder(
          padding: EdgeInsets.all(10),
           shrinkWrap: true,
           itemCount: 1000,
           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 5,
            mainAxisSpacing: 2,
          ),
          itemBuilder: (context, index) {
            final book = books[index % books.length];
            return  Column(
                children: [
              Image.asset(
                 book.image,
               width: 200,
              height: 100,
              fit: BoxFit.cover,
                   ),

            SizedBox(height: 5),
                  Text(
                book.title
               ,style: TextStyle(
                fontSize: 16,
                 fontWeight: FontWeight.bold,
                   ),
            ),
            SizedBox(height: 3),
                     Text(
            book.price
              ,style: TextStyle(
                fontSize: 14,
                 fontWeight: FontWeight.bold,
            color: Colors.deepPurple,
            ),
                 ), ], );
          },
        ),
       )


       );


  }
}
