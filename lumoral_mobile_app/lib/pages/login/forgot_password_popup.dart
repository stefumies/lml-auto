import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/validate.dart';
import 'package:provider/provider.dart';

class ForgotPasswordPopup extends StatefulWidget {
  final VoidCallback onClose;

  const ForgotPasswordPopup(this.onClose, {super.key});
  @override
  State<StatefulWidget> createState() {
    return _ForgotPasswordPopupState();
  }
}

class _ForgotPasswordPopupState extends State<ForgotPasswordPopup> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  bool _isLoading = false;

  void _handleForgotPassword() async {
    if (_formKey.currentState?.validate() == false) {
      return;
    }

    setState(() => _isLoading = true);
    final localize = getAppLocalizations(context);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _emailController.text);
      // ignore: use_build_context_synchronously
      context
          .read<EventStream>()
          .emit(Event(EventType.presentToast, metadata: ToastConfiguration(ToastState.success, localize.linkSent)));
      widget.onClose();
    } catch (e) {
      // ignore: use_build_context_synchronously
      context.read<EventStream>().emit(
          Event(EventType.presentToast, metadata: ToastConfiguration(ToastState.error, localize.couldNotSendEmail)));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              FittedBox(
                fit: BoxFit.contain,
                child: Text(localize.forgotYourPassword,
                    textAlign: TextAlign.start,
                    softWrap: true,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(height: 30),
              Text(
                localize.enterYourEMailAndWellSendYouALinkToRenewYourPassword,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: [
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
                    const SizedBox(height: 30),
                    PrimaryButton.small(localize.send, _handleForgotPassword, isLoading: _isLoading),
                  ],
                ),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
