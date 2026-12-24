import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:expense_tracker/view/screens/auth/login_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/services/google_auth_service.dart';
import '../../../services/firebase_services/firebas_auth_services.dart';
import '../../components/Custom_text_field.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  bool isPasswordHidden = true;
  bool _isChecked = false;

  onEyeTapped(){
    // if(isPasswordHidden == true){
    //   isPasswordHidden = false;
    // }else{
    //   isPasswordHidden=true;
    // }
    isPasswordHidden= !isPasswordHidden;
    setState((){});
  }
  bool isConfirmPasswordHidden = true;

  onNotEyeTapped(){
    // if(isPasswordHidden == true){
    //   isPasswordHidden = false;
    // }else{
    //   isPasswordHidden=true;
    // }
    isConfirmPasswordHidden= !isConfirmPasswordHidden;
    setState((){});
  }
TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  TextEditingController confirmPasswordController=TextEditingController();
  TextEditingController nameController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(onTap: (){Navigator.pop(context);},
                child: Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(10),
                  //width: 46,
                  //height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.PureWhiteColor,
                    border: Border.all(color: AppColors.whiteColor,
                    width: 1)
                  ),
                  child:  Icon(Icons.arrow_back_ios),
                ),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Create your account", style: TextStyle(fontSize: 30,
                  fontWeight: FontWeight.bold,color: AppColors.BlackColor),),
                  Text("Back up your expenses and use Kharcha on all your devices.", style: TextStyle(fontSize: 15,
                  fontWeight: FontWeight.w400,color: AppColors.greyColor),),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Full name", style: TextStyle(color: AppColors.greyColor, fontSize: 13,
                      fontWeight: FontWeight(600)),),
                  CustomTextField(hintText: "Your name"),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Email", style: TextStyle(color: AppColors.greyColor, fontSize: 13,
                      fontWeight: FontWeight(600)),),
                  CustomTextField(hintText: "Enter your Email", Controller: emailController),
                ],
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Password",style: TextStyle(color: AppColors.greyColor, fontSize: 13,
                      fontWeight: FontWeight(600)),),
                  CustomTextField(hintText: "Create your password", suffixIcon: isPasswordHidden? Icons.visibility_off:Icons.remove_red_eye,
                    onSuffixTap: (){onEyeTapped();},
                    isObscure: isPasswordHidden, Controller: passwordController),
                ],
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Confirm Password",style: TextStyle(color: AppColors.greyColor, fontSize: 13,
                      fontWeight: FontWeight(600)),),
                  CustomTextField(hintText: "Confirm your password", suffixIcon: isConfirmPasswordHidden? Icons.visibility_off:Icons.remove_red_eye,
                    onSuffixTap: (){onNotEyeTapped();},
                    isObscure: isConfirmPasswordHidden,Controller: confirmPasswordController),
                ],
              ),

              Row(
                children: [
                  Checkbox( value: _isChecked, activeColor: AppColors.greenColor,
                    checkColor: AppColors.PureWhiteColor,
                    // 3. Update state inside onChanged
                    onChanged: (bool? newValue) {
                      setState(() {
                        _isChecked = newValue ?? false;
                      });
                    },),
                  RichText(

                    text: TextSpan(
                      text: 'I agree to the ',
                      style: TextStyle(
                        color: AppColors.greyColor,
                        fontSize: 18,
                      ),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignUp(),
                                ),
                              );
                            },
                          text: 'terms',
                          style: TextStyle(
                            color: AppColors.BlackColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: ' and ',
                        style: TextStyle(
                          color: AppColors.greyColor,
                          fontSize: 18,),),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SignUp(),
                                ),
                              );
                            },
                          text: 'Privacy Policy',
                          style: TextStyle(
                            color: AppColors.BlackColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Custombutton(buttonText: "Create account", buttonColor: AppColors.greenColor,
                  TextColor: AppColors.PureWhiteColor, onButtonTap:(){
                FirebaseAuthServices().signupWithEmailAndPassword(
                  name:nameController.text,
                    emailAddress:emailController.text,
                    password: passwordController.text,
                  );}),
              Custombutton(buttonText: "Signup with google", buttonColor: AppColors.whiteColor, TextColor: AppColors.BlackColor, onButtonTap: () async {
      try {
      final result =
      await GoogleAuthService().signUpWithGoogle();

      print('Firebase account created: ${result.user?.uid}');
      print('Email: ${result.user?.email}');

      if (mounted && result.user != null) {
      // Navigate to your home screen here.
      }
      } catch (e) {
      print('Google sign-up failed: $e');

      if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sign-up failed: $e')),
      );
      }
      }
      },),
              Center(
                child: RichText(

                  text: TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(
                      color: AppColors.greyColor,
                      fontSize: 18,
                    ),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          },
                        text: 'Log in',
                        style: TextStyle(
                          color: AppColors.greenColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
