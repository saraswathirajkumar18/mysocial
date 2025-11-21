import 'package:flutter/material.dart';
import 'package:mysocial/view_models/login_view_model.dart';
import 'package:mysocial/views/home_screen.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final formKey = GlobalKey<FormState>();
  final mobileNumController = TextEditingController();
  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
  final loginmodelview = context.watch<LoginViewModel>();
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
      
                Center(child: Text('Welcome Back',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            SizedBox(height:6),
            Center(child: Text('Enter your mobile number to continue',
            style: TextStyle(color: Colors.grey),
            )),
            SizedBox(height:24),
                // MOBILE FIELD
                TextFormField(
                  controller: mobileNumController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Mobile Number",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value != null && value.length == 10
                          ? null
                          : "Enter valid 10-digit mobile",
                ),
      
                SizedBox(height: 16),
      
                // SEND OTP BUTTON
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: loginmodelview.sendingOtp
                        ? null
                        : () => loginmodelview.sendOtp(mobileNumController.text),
                    child: loginmodelview.sendingOtp
                        ? SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(color: Colors.white))
                        : Text("Send OTP"),
                  ),
                ),
      
      
                SizedBox(height: 24),
      
                // OTP FIELD
                TextFormField(
                  controller: otpController,
                  enabled: loginmodelview.otpEnabled,
                  keyboardType: TextInputType.number,
                  maxLength: 6,
                  buildCounter: (BuildContext context, { required int currentLength, required bool isFocused, required int? maxLength, }) {
        return null;
      },
                  decoration: InputDecoration(
                    labelText: "OTP",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      loginmodelview.otpEnabled && (value == null || value.isEmpty)
                          ? "Enter OTP"
                          : null,
                ),
      
                SizedBox(height: 16),
      
                // LOGIN BUTTON
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: loginmodelview.otpEnabled && !loginmodelview.loggingIn
                        ? () async {
                            if (formKey.currentState!.validate()) {
                              bool success = await loginmodelview.login(
                                mobileNumController.text,
                                otpController.text,
                              );
      
                              if (success) {
                              Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeScreen()),
        );
                              }
                            }
                          }
                        : null,
                    child: loginmodelview.loggingIn
                        ? SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(color: Colors.white))
                        : Text("Login"),
                  ),
                ),
      
                if (loginmodelview.errorMessage != null) ...[
                  SizedBox(height: 16),
                  Text(
                    loginmodelview.errorMessage!,
                    style: TextStyle(color: Colors.red),
                  ),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}