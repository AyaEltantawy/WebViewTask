import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/shared_widgets/custom_button.dart';
import '../../../core/shared_widgets/custom_text_button.dart';
import '../../../core/shared_widgets/custom_text_form_feild.dart';
import '../../../core/theming/colors.dart';
import '../../../core/theming/styles.dart';
import 'login_cubit.dart';
import 'login_state.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(),
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              final controller = BlocProvider.of<LoginCubit>(context);
              return Form(
                key: controller.formKey,
                child: ListView(
                  padding: EdgeInsets.only(
                    right: 20.w,
                    left: 20.w,
                    top: 20.h,
                    bottom: 20.h,
                  ),
                  children: [
                    Text("Login", style: TextStyles.font30Black700Weight),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        Text(
                          "Don’t Have an account?",
                          style: TextStyles.font16Black300Weight,
                        ),
                        CustomTextButton(
                          text: "Create New Account",

                          fontWeight: FontWeight.w700,
                          fontsize: 14,
                          color: ColorsManager.mainblue,
                          textDecoration: TextDecoration.none,
                          onpressed: () {},
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    IntlPhoneField(
                      dropdownTextStyle: TextStyles.font16Black300Weight,
                      style: TextStyles.font16Black300Weight,
                      controller: controller.phoneController,
                      decoration: InputDecoration(
                        fillColor: ColorsManager.lightgrey,
                        filled: true,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.transparent),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.blue),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: Colors.blue),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null) {
                          return 'Please enter your phone number';
                        }
                      },
                      initialCountryCode: 'EG',
                      onChanged: (phone) {
                        controller.phoneCode = phone.countryCode;
                        print("Country Code: ${phone.countryCode}");
                        print("Phone Number: ${phone.number}");
                      },
                    ),

                    CustomTextFormFeild(
                      colorText: ColorsManager.black,
                      prefixIcon: SvgPicture.asset(
                        "assets/svgs/password_icon.svg",
                      ),
                      hint: "Password",

                      controller: controller.passwordController,
                      secure: !controller.isPasswordShown,

                      suffixIcon: IconButton(
                        onPressed: controller.onPassShowClicked,
                        icon: Icon(
                          controller.isPasswordShown
                              ? AppIcons.eye
                              : AppIcons.eyeNonVisible,
                          size: 24,
                        ),
                      ),
                      upperText: "Password",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 9 characters';
                        }
                        return null;
                      },
                    ),
                    CustomTextButton(
                      text: "Forget Password ?",
                      alignment: Alignment.centerRight,
                      onpressed: () {},
                    ),

                    SizedBox(height: 20.h),
                    CustomButton(
                      onPressed: () {
                        controller.login();
                      },
                      child: Text(
                        'Login',
                        style: TextStyles.font16White700Weight,
                      ),
                    ),
                    SizedBox(height: 20.h),

                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: ColorsManager.linegrey,
                            thickness: 1,
                          ),
                        ),
                        // Text in the middle
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            'Or',
                            style: TextStyles.font12Seconderyblue400Weight,
                          ),
                        ),

                        const Expanded(
                          child: Divider(
                            color: ColorsManager.linegrey,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    Container(
                      width: 325.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          width: 1,
                          color: ColorsManager.bordergrey,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/svgs/google_logo.svg"),
                          SizedBox(width: 10.w),
                          Text(
                            "Continue With Google",
                            style: TextStyles.font14blackWei400ght,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
