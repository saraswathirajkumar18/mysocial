import 'package:flutter/cupertino.dart';

class LoginViewModel extends ChangeNotifier {
  bool otpEnabled=false;
  bool sendingOtp=false;
  bool loggingIn=false;
  String? errorMessage;
  final String mockOtp='123456';

bool validateMobile(String mobileNum)
{
  return RegExp(r'^\d{10}$').hasMatch(mobileNum);
}
Future<void> sendOtp(String mobileNum) async{
  sendingOtp=true;
  errorMessage=null;
  notifyListeners();
  await Future.delayed(Duration(seconds:2));
if(validateMobile(mobileNum)){
otpEnabled=true;
}
else{
  errorMessage='Invalid mobile number';
}
sendingOtp=false;
notifyListeners();

}
Future<bool> login(String mobileNum,String otp) async
{
  errorMessage=null;
  if(!validateMobile(mobileNum))
  {
    errorMessage='Invalid mobile number';
    notifyListeners();
    return false;
  }
  loggingIn=true;
  notifyListeners();
  await Future.delayed(Duration(seconds: 2));
  if(otp==mockOtp){
    loggingIn=false;
    notifyListeners();
    return true;
  }
  else{
    errorMessage='Incorrect OTP';
    loggingIn=false;
    notifyListeners();
    return false;
  }
} 

  void resetLoggingIn() {
    loggingIn = false;
    notifyListeners();
  }

}