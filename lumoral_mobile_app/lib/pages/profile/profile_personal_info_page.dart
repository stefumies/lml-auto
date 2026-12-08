import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_box.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_data.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_update.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/validate.dart';
import 'package:provider/provider.dart';

class ProfilePersonalInfoPage extends StatefulWidget {
  const ProfilePersonalInfoPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ProfilePersonalInfoPageState();
  }
}

class _ProfilePersonalInfoPageState extends State<ProfilePersonalInfoPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _deviceController = TextEditingController();
  final _newPasswordController = TextEditingController();
  bool _passwordChangeIsLoading = false;
  final _formKey = GlobalKey<FormState>();
  final _passwordFormKey = GlobalKey<FormState>();

  Variables$Mutation$CustomerUpdate _getVariables() {
    return Variables$Mutation$CustomerUpdate(
      input: Input$CustomerUpdateInput(
        fullName: _nameController.text.trim(),
        deviceSerialNumber: _deviceController.text,
        email: _emailController.text,
      ),
    );
  }

  void _onMutationComplete(Mutation$CustomerUpdate? result) {
    final customer = result?.customerUpdate.customer;
    if (customer == null) {
      return;
    }

    // Update firebase app instance (the instance does not listen to adminSDK changes)
    FirebaseAuth.instance.currentUser?.updateDisplayName(customer.fullName);
    FirebaseAuth.instance.currentUser?.verifyBeforeUpdateEmail(customer.email);
    context.read<EventStream>().emit(
          Event(
            EventType.presentToast,
            metadata: ToastConfiguration(ToastState.success, getAppLocalizations(context).updatedSuccessfully),
          ),
        );
    setState(() {
      _nameController.text = customer.fullName;
      _emailController.text = customer.email;
      _deviceController.text = customer.deviceSerialNumber ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
      client: client,
      child: Scaffold(
          appBar: lumoralAppBar(),
          body: CustomScrollView(
            slivers: [
              lumoralSilverAppBar(getAppLocalizations(context).personalInfo),
              SliverToBoxAdapter(child: _body),
              const SliverBottomPadding()
            ],
          )),
    );
  }

  Widget get _body => Column(
        children: [_personalDetails, _changePassword],
      );

  Widget get _personalDetails {
    final localize = getAppLocalizations(context);
    return Query$Customer$Widget(
        options: Options$Query$Customer(onError: (_) {
          context.read<EventStream>().emit(
                Event(
                  EventType.presentToast,
                  metadata: ToastConfiguration(ToastState.error, localize.errorGettingAccount),
                ),
              );
        }, onComplete: (_, result) {
          setState(() {
            _nameController.text = result?.customer.fullName ?? '';
            _emailController.text = result?.customer.email ?? "";
            _deviceController.text = result?.customer.deviceSerialNumber ?? "";
          });
        }),
        builder: (result, {fetchMore, refetch}) {
          return LumoralAppBox(
            null,
            result.isLoading,
            Mutation$CustomerUpdate$Widget(
              options: WidgetOptions$Mutation$CustomerUpdate(
                onCompleted: (_, result) {
                  _onMutationComplete(result);
                },
              ),
              builder: (mutate, result) {
                return Form(
                  key: _formKey,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Wrap(runSpacing: 12, children: [
                      Text(localize.personalDetails, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 6),
                      FormField(
                        initialValue: _nameController,
                        validator: ((value) {
                          return validate(value?.text, [
                            emptyValidator,
                            nameValidator
                          ], {
                            ErrorCode.empty: localize.fieldRequired(localize.name),
                            ErrorCode.name: localize.fieldTooShort(localize.name, 2)
                          });
                        }),
                        builder: (field) {
                          return LumoralTextField.profile(
                            localize.name,
                            localize.nameExample,
                            TextInputType.name,
                            _nameController,
                            errorText: field.hasError ? field.errorText : null,
                          );
                        },
                      ),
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
                          return LumoralTextField.profile(
                            localize.eMail,
                            localize.exampleDomainCom,
                            TextInputType.emailAddress,
                            _emailController,
                            errorText: field.hasError ? field.errorText : null,
                          );
                        },
                      ),
                      LumoralTextField.profile(
                          localize.deviceSerialNumber, "123 456 789", TextInputType.number, _deviceController),
                      Row(children: [
                        const Spacer(),
                        PrimaryButton.small(
                          localize.save,
                          () {
                            if (_formKey.currentState?.validate() == true) {
                              mutate(_getVariables());
                            }
                          },
                          isLoading: result?.isLoading,
                        ),
                        const Spacer()
                      ])
                    ]),
                  ),
                );
              },
            ),
            padding: const EdgeInsets.only(top: 22, left: 22, right: 22),
          );
        });
  }

  _changePasswordAction(String newPassword) async {
    final localize = getAppLocalizations(context);
    setState(() {
      _passwordChangeIsLoading = true;
    });

    try {
      await FirebaseAuth.instance.currentUser?.updatePassword(newPassword);
    } catch (e) {
      // ignore: use_build_context_synchronously
      context.read<EventStream>().emit(Event(EventType.presentToast,
          metadata: ToastConfiguration(ToastState.error, localize.errorChangingPassword)));
    }

    setState(() {
      _passwordChangeIsLoading = false;
    });
  }

  Widget get _changePassword {
    final localize = getAppLocalizations(context);
    return LumoralAppBox(
      null,
      false,
      Form(
        key: _passwordFormKey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(runSpacing: 12, children: [
            Text(localize.changePassword, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            FormField(
              initialValue: _newPasswordController,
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
                return LumoralTextField.profile(
                  localize.newPassword,
                  localize.typeAtLeast6Characters,
                  TextInputType.text,
                  _newPasswordController,
                  obscureText: true,
                  errorText: field.hasError ? field.errorText : null,
                );
              },
            ),
            Row(children: [
              const Spacer(),
              PrimaryButton.small(localize.save, () {
                if (_passwordFormKey.currentState?.validate() == true) {
                  _changePasswordAction(_newPasswordController.text.trim());
                }
              }, isLoading: _passwordChangeIsLoading),
              const Spacer()
            ])
          ]),
        ),
      ),
    );
  }
}
