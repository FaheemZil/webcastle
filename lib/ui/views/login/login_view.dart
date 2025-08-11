import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:test_perf/app/app.locator.dart';
import 'package:test_perf/app/app.router.dart';
import 'package:test_perf/ui/common/app_colors.dart';
import 'package:test_perf/ui/common/ui_helpers.dart';
import 'package:test_perf/ui/common/widgets/celevated_button.dart';
import 'package:test_perf/ui/common/widgets/ctext_field.dart';

import 'login_viewmodel.dart';

class LoginView extends StackedView<LoginViewModel> {
  LoginView({Key? key}) : super(key: key);
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'test@test.com');
  final _passwordController = TextEditingController(text: '12345678');
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  Future<void> _handleLogin(
      BuildContext context, LoginViewModel viewModel) async {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      await viewModel.login();

      locator<NavigationService>().navigateToHomeView();
    }
  }

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: scaffoldBackground,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      verticalSpace(60),
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: primaryGradient,
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.local_florist,
                            size: 80,
                            color: iconOnPrimary,
                          ),
                        ),
                      ),

                      verticalSpace(40),

                      // Welcome text
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      verticalSpace(8),

                      const Text(
                        'Sign in to your perfume collection',
                        style: TextStyle(
                          fontSize: 16,
                          color: textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      verticalSpace(40),

                      // Email field
                      CTextField(
                        hintText: 'Email',
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                        onSubmitted: (value) {
                          _passwordFocusNode.requestFocus();
                        },
                        validator: (value) {
                          final regex = RegExp(
                              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                          if (!regex.hasMatch(value!)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),

                      verticalSpace(16),

                      CTextField(
                        hintText: 'Password',
                        controller: _passwordController,
                        focusNode: _passwordFocusNode,
                        onSubmitted: (value) {
                          _handleLogin(context, viewModel);
                        },
                        validator: (value) {
                          if ((value?.length ?? 0) < 8) {
                            return 'Password must be at least 8 characters long';
                          }
                          return null;
                        },
                      ),

                      verticalSpace(16),

                      // Login button
                      CElevatedButton(
                        text: 'Login ',
                        onPressed: () {
                          _handleLogin(context, viewModel);
                        },
                      ),

                      verticalSpace(24),

                      // Divider
                      verticalSpace(32),

                      // Sign up text
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (viewModel.isLoading)
            ColoredBox(
              color: black.withValues(alpha: 0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            )
        ],
      ),
    );
  }

  @override
  LoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LoginViewModel();
}
