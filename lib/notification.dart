import 'package:flutter/material.dart';

class notification extends StatelessWidget {
  const notification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

   body: Column(
crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Container(
          padding: EdgeInsets.only(top: 100,left: 30),
          width: 600,
          height: 850,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(onPressed: (){Navigator.pushReplacementNamed(context,"Home");} , icon: Icon(Icons.arrow_back )),
          SizedBox(width:80 ,),
          Text("Notification",style: TextStyle(fontWeight: .bold,fontSize: 28),),
           ]),
       SizedBox(height: 50,),
       Text("Current",style: TextStyle(fontWeight: .bold,fontSize: 24,color: Colors.black),),
       SizedBox(height: 10,),
       Container(
         padding: EdgeInsets.all(10 ),
         width: 327,
         height: 80,
         decoration: BoxDecoration(
           color: Colors.white,
           borderRadius: BorderRadius.circular(14), ),
         child: Row(
           children: [
             Image.asset("assets/Images/notification 1.png",width: 48,height: 48, ),
             SizedBox(width: 10,),
             Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text("Carries fisher",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),
                 SizedBox(height: 5,),
                 Row(
                   children: [
                 Text("on the way",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.blue),),
                      SizedBox(width: 5,),
                 Text("1 items",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.grey.shade500),),
                     ],
                 ),], ),]),),
    SizedBox(height: 20,),
    Text("October 2021",style: TextStyle(fontWeight: .bold,fontSize: 24,color: Colors.black),),
  SizedBox(height: 10,),
              Container(
                padding: EdgeInsets.all(10 ),
                width: 327,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14), ),
                child: Row(
                    children: [
                      Image.asset("assets/Images/notification2.png",width: 48,height: 48, ),
                      SizedBox(width: 10,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("The Da vinci Code",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),
                          SizedBox(height: 5,),
                          Row(
                            children: [
                              Text("Delivered",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.green),),
                              SizedBox(width: 5,),
                              Text("1 items",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.grey.shade500),),
                            ],
                          ),], ),]),),
              Container(
                padding: EdgeInsets.all(10 ),
                width: 327,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14), ),
                child: Row(
                    children: [
                      Image.asset("assets/Images/notification3.png",width: 48,height: 48, ),
                      SizedBox(width: 10,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Carries fisher",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),
                          SizedBox(height: 5,),
                          Row(
                            children: [
                              Text("Delivered",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.green),),
                              SizedBox(width: 5,),
                              Text("5 items",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.grey.shade500),),
                            ],
                          ),], ),]),),
              Container(
                padding: EdgeInsets.all(10 ),
                width: 327,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14), ),
                child: Row(
                    children: [
                      Image.asset("assets/Images/notification4.png",width: 48,height: 48, ),
                      SizedBox(width: 10,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("The Waiting",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),
                          SizedBox(height: 5,),
                          Row(
                            children: [
                              Text("Cancelled",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.red),),
                              SizedBox(width: 5,),
                              Text("2 items",style: TextStyle(fontWeight: .bold,fontSize: 14,color: Colors.grey.shade500),),
                            ],
                          ),], ),]),),




    ]),
      )]) );

  }
}
