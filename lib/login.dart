import 'package:flutter/material.dart';

class logIn extends StatefulWidget {
  const logIn({super.key});

  @override
  State<logIn> createState() => _logInState();
}

class _logInState extends State<logIn> {
  TextEditingController control= TextEditingController();
  TextEditingController control1=TextEditingController();
  GlobalKey<FormState>key=GlobalKey();
  bool m=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Container(

        padding: EdgeInsets.only(top: 100,left: 10),
        width: 600,
            height: 850,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
           Text("Welcome Back👋",style: TextStyle(fontWeight: .bold,fontSize: 28),),
        SizedBox(height: 5,),
          Text("Sign to your account",style: TextStyle(fontSize: 16,fontWeight: .bold,color: Colors.grey.shade500),
          ),
          SizedBox(height: 10),
          Text("Email",style: TextStyle(fontSize: 18,fontWeight: .bold,color: Colors.black ),)
          , SizedBox(height: 10),


             Form(
              key: key,
              child:Column(
                crossAxisAlignment:CrossAxisAlignment.start
                  ,
                  children: [
               TextFormField(
                  controller: control,
               validator:(value)=>value!.isValidEmail()?null:"Not valid",
                 decoration: InputDecoration(
                    hintText: "Your mail",
                     enabledBorder:
                   OutlineInputBorder(
               borderRadius: BorderRadius.circular(14 ,),
              borderSide: BorderSide(color: Colors.grey,width:2),),
               focusedBorder: OutlineInputBorder(
             borderRadius: BorderRadius.circular(14 ),
            borderSide: BorderSide(color: Colors.grey,width:2)),
               disabledBorder: OutlineInputBorder(
                   borderRadius: BorderRadius.circular(14 ),
                borderSide: BorderSide(color: Colors.grey,width: 2)
                       )

                      ),
                    ) ,

                SizedBox(height: 10,),
              Text("Password",style: TextStyle(fontSize: 18,fontWeight: .bold,color: Colors.black ),)
              , SizedBox(height: 10),
              TextFormField(
                 controller: control1,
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
                            borderSide: BorderSide(color: Colors.grey,width: 2),
                            borderRadius: BorderRadius.circular(14)),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey,width: 2),
                            borderRadius: BorderRadius.circular(14)),
                        disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey,width: 2),
                            borderRadius: BorderRadius.circular(14)),

                      ),
                    ),
                    SizedBox(height: 10,),
                    Row(
                       crossAxisAlignment: CrossAxisAlignment.start,
                        children: [TextButton(onPressed:() {}, child: Text("Forget Password?",style: TextStyle(
                            color: Colors.deepPurple,fontWeight: .bold,fontSize: 16
                        ), ) ,
                        ),]),


                    SizedBox(height: 30),
                   Row(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                    SizedBox(
                       width: 350,
                       height: 50,

                     child: MaterialButton(onPressed:(){
                        if(key.currentState!.validate())
                          Navigator.pushNamedAndRemoveUntil(context,"Home",(route) => false);
                      },
                        child: Text("Login",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: .bold,), ),
                        color: Colors.deepPurple,
                        shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))   ,

                      ),

                      ) ]),
                    SizedBox(height: 5,),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [  Text("Do not have an account?",style: TextStyle(
                            color: Colors.grey.shade500,fontWeight: .bold,fontSize: 16
                        ), ) ,
                          SizedBox(width: 5,),
                          TextButton(onPressed:() {
                            Navigator.pushNamed(context,"signUp");
                          }, child: Text("signUp",style: TextStyle(
                              color: Colors.deepPurple,fontWeight: .bold,fontSize: 16
                          ), ) ,     ),]),
                    SizedBox(height: 10),
                    Row(
                      children: [Expanded(child:Divider(thickness: 2,color: Colors.grey,endIndent:2 ,), ),
                        Text("Or with",style: TextStyle(color: Colors.grey,fontSize: 14,fontWeight: .bold),),
                        Expanded(child:Divider(thickness: 2,color: Colors.grey,indent: 2 ,), ),
                      ],
                    ),
                SizedBox(height: 10,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                    SizedBox(
                      width: 350,
                      height: 50,

                      child: MaterialButton(onPressed:(){}, color: Colors.white,
                        shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))   ,
                        child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                        SizedBox(width: 20,),
                      Image.asset("assets/Images/Google - Original.png",width: 16,height: 16,)
                       ,SizedBox(width: 10,),
                       Text("Sign in with Google", textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: .bold,), ),

                      ]),  ), )]),
                    SizedBox(height:5,),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 350,
                            height: 50,

                            child: MaterialButton(onPressed:(){}, color: Colors.white,
                              shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))   ,
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(width: 20,),
                                    Image.asset("assets/Images/Apple - Original.png",width: 16,height: 16,)
                                    ,SizedBox(width: 10,),
                                    Text("Sign in with Apple", textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: .bold,), ),

                                  ]),  ), )]),




                  ]))])));
  }
}
extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp( r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$') .hasMatch(this);
  }
}