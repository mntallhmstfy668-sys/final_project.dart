import 'package:flutter/material.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  TextEditingController control= TextEditingController();
  TextEditingController control1=TextEditingController();
  TextEditingController control2= TextEditingController();
  GlobalKey<FormState>key=GlobalKey();
  bool m=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(
        padding: EdgeInsets.only(top: 70,left: 10),
        width: 600,
        height: 850,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Icon(Icons.arrow_back,size: 30,),
      SizedBox(height:30 ,),
      Text("Sign Up",style: TextStyle(color: Colors.black,fontSize:28,fontWeight: .bold, ), )
      ,SizedBox(height:5 ,),
      Text("Create account and choose favorite menu",style: TextStyle(color: Colors.grey.shade500,fontSize:17,fontWeight: .bold,wordSpacing:3 ), )
      ,SizedBox(height:10),
        Text("Name",style: TextStyle(color: Colors.black,fontSize:18,fontWeight: .bold, ), )
        ,SizedBox(height:10),
        SizedBox(height: 3,),
        Form(
          key: key,
          child:Column(
              children: [
                TextFormField(
                  controller: control,
                  validator:(value)=>value!.length<3?"Not valid":null,
                  decoration: InputDecoration(
                      hintText: "Your Name",
                      enabledBorder:
                      OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14 ,),
                        borderSide: BorderSide(color: Colors.grey,width: 3),),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14 ),
                          borderSide: BorderSide(color: Colors.grey,width: 3)
                      ),
                      disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14 ),
                          borderSide: BorderSide(color: Colors.grey,width: 3)
                      )

                  ),
                ) ,
                SizedBox(height: 10,),
       Row( crossAxisAlignment: CrossAxisAlignment.start,
         children: [
             Text("Email ",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),])
               ,SizedBox(height: 3,),
                TextFormField(
                  controller: control1,
                  validator:(value)=>value!.isValidEmail()?null:"Not valid",
                  decoration: InputDecoration(
                      hintText: "Your mail",
                      enabledBorder:
                      OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14 ,),
                        borderSide: BorderSide(color: Colors.grey,width: 3),),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14 ),
                          borderSide: BorderSide(color: Colors.grey,width: 3)
                      ),
                      disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14 ),
                          borderSide: BorderSide(color: Colors.grey,width: 3)
                      )

                  ),
                ) ,
                SizedBox(height: 10,),
                Row( crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text(" Password",style: TextStyle(fontWeight: .bold,fontSize: 18,color: Colors.black),),]),
                 SizedBox(height: 3,),
                TextFormField(
                  controller: control2,
                  validator: (value)=>value!.length<8?"Not valid":null,
                  obscureText:m?false:true,
                  decoration:InputDecoration(
                    hintText: "Your Password",
                     suffixIcon: IconButton(onPressed:(){
                      setState(() {
                        m=!m;
                      });
                    }, icon: m? Icon(Icons.visibility ):Icon(Icons.visibility_off )),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey,width: 3),
                        borderRadius: BorderRadius.circular(14)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey,width: 3),
                        borderRadius: BorderRadius.circular(14)),
                    disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey,width: 3),
                        borderRadius: BorderRadius.circular(14)),

                  ),
                ),

      ]),
        ),
        SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        SizedBox(
          width: 350,
          height: 50,
          child: MaterialButton(onPressed:(){
            if(key.currentState!.validate())
              Navigator.pushReplacementNamed(context,"logIn");
          },
            child: Text("Register",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: .bold,), ),
            color: Colors.deepPurple,
            shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))   ,
          ),
        ),
            ],
        ),
            SizedBox(height: 10,),
             Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [  Text("Have an account?",style: TextStyle(
                    color: Colors.grey.shade500,fontWeight: .bold,fontSize: 16
                ), ) ,
                  SizedBox(width: 10,),
                  TextButton(onPressed:() {
                    Navigator.pushReplacementNamed(context,"logIn ");
                  }, child: Text("Sign In",style: TextStyle(
                     color:  Color(0xff54408C),
                      fontWeight: .bold,fontSize: 16
                  ), ) ,


                  ),]),
             SizedBox(height: 130),
        Center(child: Text("By clicking Register, you agree to our",style: TextStyle(color: Colors.grey.shade500,fontSize: 16,fontWeight: .bold),),),
        Center(child: Text("Terms and Data Policy",style: TextStyle(color: Colors.purple,fontSize: 16,fontWeight: .bold),),



        )])));
  }
}
extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp( r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$') .hasMatch(this);
  }
}