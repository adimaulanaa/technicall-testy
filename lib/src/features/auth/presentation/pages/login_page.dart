import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technical_test/src/core/botton.dart';
import 'package:technical_test/src/core/hendle_popup_response.dart';
import 'package:technical_test/src/core/loading/custom_loading.dart';
import 'package:technical_test/src/core/text_input.dart';
import 'package:technical_test/src/features/auth/domain/entities/auth_entity.dart';
import 'package:technical_test/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:technical_test/src/features/auth/presentation/bloc/auth_event.dart';
import 'package:technical_test/src/features/auth/presentation/bloc/auth_state.dart';
import 'package:technical_test/src/features/dashboard/presentation/pages/dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late AuthBloc _authBloc;
  final _usernameCtr = TextEditingController();
  final _passwordCtr = TextEditingController();
  bool hidePassword = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoginLoading) {
            LoadingDialog.show(context);
          } else if (state is LoginLoaded) {
            LoadingDialog.hide(context);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const DashboardPage()),
            );
          } else if (state is LoginFailure) {
            LoadingDialog.hide(context);
            showSnackBar(context, state.message, isError: true);
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            return bodyData(size, context);
          },
        ),
      ),
    );
  }

  Padding bodyData(Size size, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 25, left: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: size.height * 0.1),
          Center(
            child: Text(
              "Login Page",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: size.height * 0.1),
          UITextInput(
            label: "Username",
            hint: "Masukan Username",
            controller: _usernameCtr,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 20),
          UITextInput(
            label: "Password",
            hint: "Masukan Password",
            controller: _passwordCtr,
            obscureText: hidePassword,
            textInputAction: TextInputAction.next,
            onFieldSubmitted: (value) {
              sendLogin(context);
            },
            suffix: InkWell(
              onTap: () {
                setState(() {
                  hidePassword = !hidePassword;
                });
              },
              child: Icon(
                hidePassword ? Icons.visibility : Icons.visibility_off,
              ),
            ),
          ),
          SizedBox(height: size.height * 0.1),
          CustomButton(
            expanded: true,
            type: UIButtonType.filled,
            size: UIButtonSize.medium,
            child: Text("Masuk"),
            onPressed: () {
              sendLogin(context);
            },
          ),
        ],
      ),
    );
  }

  void sendLogin(BuildContext context) {
    AuthEntity login = AuthEntity(
      username: _usernameCtr.text,
      password: _passwordCtr.text,
    );
    _authBloc.add(LoginRequested(login));
  }

  void showSnackBar(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
