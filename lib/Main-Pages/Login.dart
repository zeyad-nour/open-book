import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:open_book_fixed/Main-Pages/homepage.dart';
import 'package:open_book_fixed/customwidget/widgetStayle.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Loging extends StatefulWidget {
  const Loging({super.key});

  @override
  State<Loging> createState() => _LogingState();
}

class _LogingState extends State<Loging> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<UserCredential> signInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn();
    await googleSignIn.signOut();
    final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

    if (googleUser == null) {
      throw FirebaseAuthException(
        code: 'ERROR_ABORTED_BY_USER',
        message: 'Sign in aborted by user',
      );
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final OAuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 182, 222, 255),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("images/R1.png", fit: BoxFit.contain),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 3000),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    const SizedBox(height: 80),

                    const Center(
                      child: Text(
                        "Welcome In",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    Center(
                      child: Row(
                        children: [
                          Text(
                            "     Open Book ",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 35,
                              color: Colors.blueGrey,
                            ),
                          ),
                          Text(
                            "App",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 35,
                              // ignore: deprecated_member_use
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Center(
                      child: Text(
                        "Please Login",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 290),
                    FormStayle(
                      Paddingvalue: 10,
                      // ignore: deprecated_member_use
                      backgroundForm: Colors.white.withOpacity(0.9),
                      Fill: true,
                      widthBorder: 3,
                      Hint: Text("Emil"),
                      MaxLength: 60,
                      ColorBorder: Colors.black,
                      PreFixicon: Icon(Icons.email),
                      FontSize: 20,
                      colorhint: Colors.grey,
                      controller: emailController,
                      Valid: () {},
                    ),

                    FormStayle(
                      Paddingvalue: 10,
                      // ignore: deprecated_member_use
                      backgroundForm: Colors.white.withOpacity(0.9),
                      Fill: true,
                      widthBorder: 3,
                      Hint: Text("password"),
                      MaxLength: 60,
                      ColorBorder: Colors.black,
                      PreFixicon: Icon(Icons.lock_open_rounded),
                      FontSize: 20,
                      colorhint: Colors.grey,
                      controller: passwordController,
                      Valid: () {},
                    ),
                    const SizedBox(height: 30),

                    //Button Login
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    InkWell(
                      onTap: () async {
                        try {
                          final userdata = await signInWithGoogle();
                          final SharedPreferences pref =
                              await SharedPreferences.getInstance();
                          await pref.setString(
                            "user_email",
                            userdata.user?.email ?? "",
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Login succsesful")),
                          );

                          Navigator.pushReplacement(
                            context,
                            PageTransition(
                              type: PageTransitionType
                                  .scale, // أو slideRight, leftToRight, scale, etc.
                              alignment: Alignment.center,
                              duration: Duration(milliseconds: 1800),
                              child: Homepage(),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Login failed: $e")),
                          );
                        }
                      },
                      child: Container(
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("images/G.jpg", width: 24, height: 24),
                            const SizedBox(width: 12),
                            const Text(
                              "Login with Google",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
