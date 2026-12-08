import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/buttons.dart';
import 'package:lumoral_mobile_app/common/checkbox.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/multiple_choice_question.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';
import 'package:lumoral_mobile_app/common/toast.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/auth/create_account.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/pages/onboarding/onboarding_change_language_popup.dart';
import 'package:lumoral_mobile_app/pages/terms/terms_and_conditions.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/locale.dart';
import 'package:lumoral_mobile_app/services/analytics_service.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/validate.dart';
import 'package:provider/provider.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreateAccountPageState();
  }
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _deviceNumberController = TextEditingController();
  late String _timeZone;
  bool _agreedsTermsAndConditions = false;
  bool _acceptsMarketing = false;
  List<String> _reasonForPurchase = [];
  final _formKey = GlobalKey<FormState>();
  Enum$LanguageCode selectedLanguage = Enum$LanguageCode.EN;

  Future<void> _onCompleted(Mutation$customerCreate? result) async {
    if (result == null) {
      return;
    }
    context.read<EventStream>().emit(
          Event(
            EventType.presentToast,
            metadata: ToastConfiguration(ToastState.success, getAppLocalizations(context).accountCreatedSuccessfully),
          ),
        );
    Navigator.pop(context);
    AnalyticsService.shared.track("signed_up", null);
  }

  Variables$Mutation$customerCreate _getVariables() {
    return Variables$Mutation$customerCreate(
      input: Input$CustomerCreateInput(
        acceptsMarketing: _acceptsMarketing,
        agreedsTermsAndConditions: _agreedsTermsAndConditions,
        deviceSerialNumber: _deviceNumberController.text,
        email: _emailController.text,
        fullName: _nameController.text.trim(),
        password: _passwordController.text,
        reasonOfPurchase: _reasonForPurchase,
        languageCode: selectedLanguage,
        timeZone: _timeZone,
      ),
    );
  }

  void _onMutationError(OperationException? error) {
    // @TODO improve
    final userError = error?.graphqlErrors.firstWhere((e) => e.extensions?['code'] == "BAD_USER_INPUT");
    context.read<EventStream>().emit(
          Event(
            EventType.presentToast,
            metadata: ToastConfiguration(
                ToastState.error, userError?.message ?? getAppLocalizations(context).errorCreatingAccount),
          ),
        );
  }

  @override
  void initState() {
    super.initState();
    FlutterTimezone.getLocalTimezone().then((value) => setState(() {
          _timeZone = value.identifier;
        }));
    context.read<AppLocale>().getLanguageCode().then((value) {
      selectedLanguage = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final localize = getAppLocalizations(context);
    return GraphQLProvider(
      client: client,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: lumoralAppBar(actions: [OnboardingChangeLanguagePopup(context)]),
        body: SafeArea(
          child: ScrollConfiguration(
            behavior: const ScrollBehavior(),
            child: Mutation$customerCreate$Widget(
              options: WidgetOptions$Mutation$customerCreate(
                onError: _onMutationError,
                onCompleted: (_, result) => _onCompleted(result),
              ),
              builder: (mutate, result) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 33),
                            child: Text(localize.createAccount,
                                style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w700)),
                          ),
                          const SizedBox(height: 30),
                          // Name field
                          FormField(
                            initialValue: _nameController,
                            validator: ((value) {
                              return validate(value?.text, [
                                emptyValidator,
                                nameValidator
                              ], {
                                ErrorCode.empty: localize.fieldRequired(localize.name),
                                ErrorCode.name: localize.fieldTooShort(localize.name, 3)
                              });
                            }),
                            builder: (field) {
                              return LumoralTextField.login(
                                localize.name,
                                localize.nameExample,
                                TextInputType.name,
                                _nameController,
                                errorText: field.hasError ? field.errorText : null,
                              );
                            },
                          ),
                          const SizedBox(height: 22),
                          // email field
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
                          // Password field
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
                          const SizedBox(height: 22),
                          LumoralTextField.login(
                              localize.deviceSerialNumber, "123 456 789", TextInputType.text, _deviceNumberController),
                          const SizedBox(height: 30),
                          MultipleChoiceQuestion(
                              localize.reasonOfPurchase,
                              [
                                localize.dentistOrDentalHygienistRecommended,
                                localize.friendRecommended,
                                localize.dueToAdvertisement
                              ],
                              true, (selecteds) {
                            setState(() {
                              _reasonForPurchase = selecteds;
                            });
                          }),
                          const SizedBox(height: 50),
                          AppCheckbox(
                            isSelected: _acceptsMarketing,
                            onChanged: (value) => setState(() {
                              _acceptsMarketing = value ?? false;
                            }),
                            child: AppCheckbox.text(
                              localize.iAgreeToReceiveEmails,
                            ),
                          ),
                          const SizedBox(height: 30),
                          FormField(
                            initialValue: _agreedsTermsAndConditions,
                            validator: ((value) {
                              return validate(value, [
                                termsAndConditionsValidator
                              ], {
                                ErrorCode.termsAndConditions: localize.mustAgreeTaC,
                              });
                            }),
                            builder: (field) {
                              return AppCheckbox(
                                isSelected: _agreedsTermsAndConditions,
                                onChanged: (value) => setState(() {
                                  _agreedsTermsAndConditions = value ?? false;
                                  field.didChange(_agreedsTermsAndConditions);
                                }),
                                errorText: field.hasError ? field.errorText : null,
                                child: Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      text: "${localize.iAgreeToThe} ",
                                      style: const TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: localize.termsAndConditions,
                                          style: const TextStyle(
                                            decoration: TextDecoration.underline,
                                            decorationColor: Colors.black,
                                            decorationThickness: 2,
                                          ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              Navigator.push(context,
                                                  MaterialPageRoute<void>(builder: (BuildContext context) {
                                                return const TermsAndConditionsPage();
                                              }));
                                            },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 22),
                          Align(
                            alignment: Alignment.center,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 22),
                              child: PrimaryButton.small(
                                localize.confirm,
                                () {
                                  if (_formKey.currentState?.validate() == true) {
                                    mutate(_getVariables());
                                  }
                                },
                                isLoading: result?.isLoading,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
