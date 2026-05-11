import 'package:evely/core/resourse/assetsmanger.dart';
import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:evely/core/resourse/routesmanger/app_routes.dart';
import 'package:evely/core/resourse/validators.dart';
import 'package:evely/core/widgets/customelvevateedbuttom.dart';
import 'package:evely/core/widgets/customtextbuttom.dart';
import 'package:evely/core/widgets/customtextformfaild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  bool securepassword = true;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 8, right: 8),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                Image.asset(images.evelylogo),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 16.h,
                    ),
                    customtextformfaild(
                        validator: Validators.validatemail,
                        lebaltext: 'E-mail',
                        prefixsicon: Icon(Icons.email),
                        keyboardtype: TextInputType.emailAddress),
                    SizedBox(
                      height: 16.h,
                    ),
                    customtextformfaild(
                        validator: Validators.validatpassword,
                        issecure: securepassword,
                        sufficx: IconButton(
                          onPressed: () {
                            _ontogglepasswordIconClicked();
                          },
                          icon: Icon(
                            securepassword == false
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                        lebaltext: 'password',
                        prefixsicon: const Icon(Icons.lock),
                        keyboardtype: TextInputType.visiblePassword),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: customtextbuttom(
                        text: 'Forgetpassword',
                        onpress: () {},
                      ),
                    ),
                    customelevatedbuttom(
                        text: 'Login',
                        onpress: () {
                          if (formkey.currentState?.validate() == false) {
                            return;
                          }
                        }),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have Account?",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        customtextbuttom(
                            text: 'Create Account',
                            onpress: () {
                              Navigator.pushReplacementNamed(
                                  context, approutes.register);
                            }),
                        SizedBox(
                          height: 24.h,
                        ),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        indent: 42.w,
                        endIndent: 16.w,
                        thickness: 1,
                        color: ColorsManger.Blue,
                      ),
                    ),
                    Text(
                      'Or',
                      style: GoogleFonts.inter(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: ColorsManger.Blue),
                    ),
                    Expanded(
                      child: Divider(
                        indent: 16.w,
                        endIndent: 42.w,
                        thickness: 1,
                        color: ColorsManger.Blue,
                      ),
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                  ],
                ),
                OutlinedButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/images/super g.svg'),
                        SizedBox(
                          width: 4.w,
                        ),
                        Text(
                          'Login with google',
                          style: GoogleFonts.inter(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w500,
                              color: ColorsManger.Blue),
                        )
                      ],
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _ontogglepasswordIconClicked() {
    return setState(() {
      securepassword = !securepassword;
    });
  }
}
