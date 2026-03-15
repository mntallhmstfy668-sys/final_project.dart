import 'package:dots_indicator/dots_indicator.dart';
import 'package:final_project_flutter/login.dart';
import 'package:flutter/material.dart';
class dataModel{
  String path;
  String title;
  String description;
  dataModel(
      {required this.path,required this.title,
        required this.description});
  
}

class onboarding extends StatefulWidget {
  const onboarding({super.key});

  @override
  State<onboarding> createState() => _onboardingState();
}
class _onboardingState extends State<onboarding> {
  List<dataModel>data=[
    dataModel(path: "assets/Images/on.png", title: "Now reading books will be easier", description: " Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us."),
    dataModel(path: "assets/Images/bord.png", title: "Your Bookish Soulmate Awaits", description: "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience."),
    dataModel(path: "assets/Images/ding.png", title: "Start Your Adventure", description: "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!"),
  ];
  int currentIndex = 0;
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
           body:Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.start,

         children: [
           SizedBox(height: 50,),
       TextButton(onPressed: (){} , child: Text("Skip",style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.deepPurple),)),
        SizedBox(height: 10,),
       Center(child:  Column(
      crossAxisAlignment: CrossAxisAlignment.center,
         children: [
       SizedBox(height: 50,),
        SizedBox(height: 300,child:
         PageView.builder(
           controller: _controller,
           onPageChanged: (index){
             setState(() {
               currentIndex=index;
             });
           },
             itemCount: data.length,
        itemBuilder: (BuildContext context, int index) {
            final item =data[index];
    return Image.asset(item.path,fit: BoxFit.contain,width: 320,height: 320,);
    })),

          SizedBox(height: 40),
          Text(
            data[currentIndex].title,
            style: TextStyle(fontSize: 25, fontWeight: .bold),
          ),
          SizedBox(height: 20),
          Text(data[currentIndex].description, textAlign: .center,
            style: TextStyle(fontSize: 20, ),
          ),
           SizedBox(height: 20),
           DotsIndicator(
             dotsCount: data.length,
             position: currentIndex.toDouble(),
             decorator: DotsDecorator(
               size: const Size.square(9.0),
               activeSize: const Size(18.0, 9.0),
               activeShape: RoundedRectangleBorder(
                 borderRadius: BorderRadius.circular(5.0),
               ),
             ),
           ),

            SizedBox(height:80,),
            SizedBox(
               width: 327,
               height: 56,
               child:  ElevatedButton(

                 style: ElevatedButton.styleFrom(backgroundColor: Color(0xff5F32E1),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),alignment: .center ),
                 onPressed: () {
                   if (currentIndex < data.length - 1) {
                     _controller.nextPage(
                       duration: Duration(milliseconds: 300),
                       curve: Curves.easeIn,
                     );
                   } else {
                     Navigator.of(context).pushReplacement(
                       MaterialPageRoute(builder: (context) => logIn()),
                     );
                   }
                 },
                 child: Text(
                   currentIndex != 2 ? "Continue" : "GetStarted",
                   style: TextStyle(color: Colors.white,fontSize: 16, fontWeight: FontWeight.bold),
                 ),
               )),
          ]
           )







           )








               ]));
  }}
