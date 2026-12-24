import 'package:expense_tracker/Utils/app_assets.dart';
import 'package:expense_tracker/Utils/app_colors.dart';
import 'package:expense_tracker/view/components/CustomButton.dart';
import 'package:expense_tracker/view/components/Custom_text_field.dart';
import 'package:expense_tracker/view/screens/auth/sign_up.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:expense_tracker/services/google_auth_service.dart';
import '../../../services/firebase_services/firebas_auth_services.dart';
import '../main_screen/bottom_nav_home.dart';
import '../main_screen/bottom_nav_screens/home_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPasswordHidden = true;

  onEyeTapped(){
    // if(isPasswordHidden == true){
    //   isPasswordHidden = false;
    // }else{
    //   isPasswordHidden=true;
    // }
    isPasswordHidden= !isPasswordHidden;
    setState((){});
  }
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();


  final GoogleAuthService _googleAuthService = GoogleAuthService();

  Future<void> loginWithGoogle() async {
    try {
      final userCredential =
      await _googleAuthService.signUpWithGoogle();

      if (userCredential == null || !mounted) return;

      // Navigate to your home screen after successful login.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BottomNavHome(),
        ),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login failed: ${e.message ?? e.code}'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Google login failed: $e')),
      );
    }
  }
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
              Container(
                //margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(15),
                //height: 60,
                // width: 60,
                decoration: BoxDecoration(color: AppColors.greenColor,
                borderRadius: BorderRadius.circular(15)),
                child: Image.asset(AppAssets.walletIcon,scale: 2,)
                //Icon(Icons.wallet, color: Colors.white,),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Welcome back", style: TextStyle(fontSize: 26,
                  fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.plusJakartaSans().fontFamily),

                  ),
                  Text("Login to see your expenses on any device.",
                    style: TextStyle(color: AppColors.greyColor, fontSize: 16),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Email", style: TextStyle(color: AppColors.greyColor, fontSize: 13,
                      fontWeight: FontWeight(600)),),
                  CustomTextField(hintText: "Enter your Email",Controller: emailController),
                ],
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("Password",style: TextStyle(color: AppColors.greyColor, fontSize: 13,
                      fontWeight: FontWeight(600)),),
                  CustomTextField(hintText: "Enter your password",
                    suffixIcon: isPasswordHidden? Icons.visibility_off:Icons.remove_red_eye,
                  onSuffixTap: (){onEyeTapped();},
                  isObscure: isPasswordHidden,Controller: passwordController),
                ],
              ),
              Align(
                alignment: AlignmentGeometry.centerEnd,
                child: Text("Forgot password?",style: TextStyle(color: AppColors.greenColor,
                fontWeight: FontWeight(700),fontSize: 16),),
              ),
             Column(crossAxisAlignment: CrossAxisAlignment.start,
               spacing: 5,
               children: [
                 Custombutton(buttonText: "Log in", buttonColor: AppColors.greenColor, TextColor: AppColors.PureWhiteColor,
                 onButtonTap: (){FirebaseAuthServices().loginWithEmailAndPassword(
                     emailAddress:emailController.text,
                     password: passwordController.text,context: context);}),
                  Row(
                    children: [Expanded(
                      child: Divider(
                        height: 5,
                        thickness: 2,
                        indent: 12,
                        endIndent: 15,
                      ),
                    ),
                    Text("or"),

                    Expanded(
                      child: Divider( height: 5,
                        thickness: 2,
                        indent: 12,
                        endIndent: 15,),
                    )],
                  ),
                  Custombutton(buttonText: "Continue with Google", buttonColor: AppColors.PureWhiteColor, TextColor: AppColors.BlackColor,
             onButtonTap: (){loginWithGoogle();}
          ),
               ],
             ),
              SizedBox(height: 100,
                child: Center(
                  child: RichText(

                    text: TextSpan(
                      text: 'New to Kharcha? ',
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
                          text: 'Create account',
                          style: TextStyle(
                            color: AppColors.greenColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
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
