import 'package:evely/core/resourse/assetsmanger.dart';
import 'package:evely/core/resourse/routesmanger/app_routes.dart';
import 'package:evely/core/resourse/validators.dart';
import 'package:evely/core/widgets/customelvevateedbuttom.dart';
import 'package:evely/core/widgets/customtextbuttom.dart';
import 'package:evely/core/widgets/customtextformfaild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  bool securepassword = true;
  bool securerpassword = true;
  late TextEditingController namecontroller;
  late TextEditingController emailcontroller;
  late TextEditingController passwordcontroller;
  late TextEditingController repasswordcontroller;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();

  @override
  void initState() {
    namecontroller = TextEditingController();
    emailcontroller = TextEditingController();
    passwordcontroller = TextEditingController();
    repasswordcontroller = TextEditingController();
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    namecontroller.dispose();
    emailcontroller.dispose();
    passwordcontroller.dispose();
    repasswordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: REdgeInsets.symmetric(horizontal: 8.0, vertical: 10),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: Column(
                children: [
                  Center(child: Image.asset(images.evelylogo)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 24.h,
                      ),
                      customtextformfaild(
                          controller: namecontroller,
                          validator: Validators.validateName,
                          lebaltext: 'Name',
                          prefixsicon: Icon(Icons.person),
                          keyboardtype: TextInputType.name),
                      SizedBox(
                        height: 16.h,
                      ),
                      customtextformfaild(
                          controller: emailcontroller,
                          validator: Validators.validatemail,
                          lebaltext: 'E-mail',
                          prefixsicon: Icon(Icons.email),
                          keyboardtype: TextInputType.emailAddress),
                      SizedBox(
                        height: 16.h,
                      ),
                      customtextformfaild(
                          controller: passwordcontroller,
                          validator: Validators.validatpassword,
                          issecure: securepassword,
                          sufficx: IconButton(
                              onPressed: _ontogglepasswordIconClicked,
                              icon: Icon(securepassword
                                  ? Icons.visibility_off
                                  : Icons.visibility)),
                          lebaltext: 'password',
                          prefixsicon: Icon(Icons.lock),
                          keyboardtype: TextInputType.visiblePassword),
                      SizedBox(
                        height: 16.h,
                      ),
                      customtextformfaild(
                          controller: repasswordcontroller,
                          validator: (input) {
                            if (input == null) {
                              if (input == null || input.trim().isEmpty) {
                                return 'plz confirm password';
                              }
                            }
                            if (input != passwordcontroller.text) {
                              return "password doesn't match";
                            }
                            return null;
                          },
                          issecure: securerpassword,
                          sufficx: IconButton(
                              onPressed: _ontoggleRpasswordIconClicked,
                              icon: Icon(securerpassword
                                  ? Icons.visibility_off
                                  : Icons.visibility)),
                          lebaltext: 'Re-password',
                          prefixsicon: const Icon(Icons.lock),
                          keyboardtype: TextInputType.visiblePassword),
                      SizedBox(
                        height: 16.h,
                      ),
                      customelevatedbuttom(
                        text: 'Create Account',
                        onpress: () {
                          if (formkey.currentState?.validate() == false) {
                            return;
                          }
                        },
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .pushReplacementNamed(approutes.mainlayout);
                        },
                        child: Text("Already Have Account ?",
                            style: Theme.of(context).textTheme.bodySmall),
                      ),
                      customtextbuttom(
                        onpress: () {
                          Navigator.pushReplacementNamed(
                              context, approutes.login);
                        },
                        text: 'Login',
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _ontogglepasswordIconClicked() {
    setState(() {
      securepassword = !securepassword;
    });
  }

  void _ontoggleRpasswordIconClicked() {
    setState(() {
      securerpassword = !securerpassword;
    });
  }
}
