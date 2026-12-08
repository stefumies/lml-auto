import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/popup_container.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_update.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/login/forgot_password_popup.dart';
import 'package:lumoral_mobile_app/pages/onboarding/onboarding_change_language_popup.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/providers/treatments_date_range.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/validate.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onCreateAccount;
  final VoidCallback onBack;

  const LoginPage(this.onCreateAccount, this.onBack, {super.key});
  @override
  State<StatefulWidget> createState() {
    return _LoginPageState();
  }
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  String _getAuthErrorMessage(FirebaseAuthException e) {
    final localize = getAppLocalizations(context);
    switch (e.code) {
      case 'invalid-email':
        return localize.fieldBadlyFormatted(localize.eMail);
      case 'user-disabled':
        return localize.errorAccountDisabled;
      case 'wrong-password':
        return localize.errorInvalidPassword;
      case 'user-not-found':
        return localize.errorNoAccountForEmail;
      default:
        return localize.errorLoggingIn;
    }
  }

  void _resetProviders() {
    context.read<TreatmentTimerController>().reset();
    context.read<TreatmentsDateRange>().reset();
  }

  // We need to change the user's language code if the language was changed during the onboarding phase.
  // To achieve this, shouldUpdateUser controls whether or not to update the user before logging in.
  Future<void> _handleUserLocale() async {
    final appLocale = context.read<AppLocale>();
    if (mounted && appLocale.shouldUpdateUser) {
      final languageCode = await appLocale.getLanguageCode();
      await client.value.mutate$CustomerUpdate(Options$Mutation$CustomerUpdate(
          variables: Variables$Mutation$CustomerUpdate(input: Input$CustomerUpdateInput(languageCode: languageCode))));
      appLocale.setShouldUpdateUser(false);
    }
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState?.validate() == false) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      _resetProviders();
      await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: _emailController.text.trim(), password: _passwordController.text.trim());
      if (mounted) {
        await _handleUserLocale();
      }
    } on FirebaseAuthException catch (e) {
      // ignore: use_build_context_synchronously
      context.read<EventStream>().emit(
            Event(
              EventType.presentToast,
              metadata: ToastConfiguration(ToastState.error, _getAuthErrorMessage(e)),
            ),
          );
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }  
  }

  void _presentResetPasswordPopup() {
    Widget popup = PopupContainerView(ForgotPasswordPopup(() {
      context.read<EventStream>().emit(const Event(EventType.dismissPopup));
    }), Colors.black.withAlpha(100), MainAxisAlignment.center);
    context.read<EventStream>().emit(Event(EventType.presentPopup, metadata: popup));
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: lumoralAppBar(actions: [OnboardingChangeLanguagePopup(context)]),
      body: SafeArea(
        child: ScrollConfiguration(
          behavior: const ScrollBehavior(),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 33),
                      child: Text(localize.logInOrCreateAccount,
                          style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 30),
                    FormField(
                      initialValue: _emailController,
                      validator: ((value) {
                        return validate(value?.text, [
                          emptyValidator,
                          emailValidator
                        ], {
                          ErrorCode.empty: localize.fieldRequired(localize.eMail),
                          ErrorCode.email: localize.fieldBadlyFormatted(localize.eMail)
                        });
                      }),
                      builder: (field) {
                        return LumoralTextField.login(
                          localize.eMail,
                          localize.exampleDomainCom,
                          TextInputType.emailAddress,
                          _emailController,
                          errorText: field.hasError ? field.errorText : null,
                        );
                      },
                    ),
                    const SizedBox(height: 22),
                    FormField(
                      initialValue: _passwordController,
                      validator: ((value) {
                        return validate(value?.text, [
                          emptyValidator,
                          passwordValidator
                        ], {
                          ErrorCode.empty: localize.fieldRequired(localize.password),
                          ErrorCode.password: localize.fieldTooShort(localize.password, 6)
                        });
                      }),
                      builder: (field) {
                        return LumoralTextField.login(
                          localize.password,
                          localize.typeAtLeast6Characters,
                          TextInputType.text,
                          _passwordController,
                          obscureText: true,
                          errorText: field.hasError ? field.errorText : null,
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    GestureDetector(
                      onTap: _presentResetPasswordPopup,
                      child: Center(
                        child: Text(
                          localize.forgotYourPassword,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              decorationColor: AppColors.gray3,
                              shadows: [Shadow(color: AppColors.gray3, offset: const Offset(0, -6))],
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration.underline,
                              decorationThickness: 2,
                              color: Colors.transparent),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Align(
                      alignment: Alignment.center,
                      child: PrimaryButton.small(
                        localize.logInWithEMail,
                        _handleLogin,
                        isLoading: _isLoading,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 22),
                        child: SecondaryButton.small(localize.createAccount, () {
                          widget.onCreateAccount();
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
