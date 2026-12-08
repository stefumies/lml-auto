import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/utils/dimensions.dart';

class TermsAndConditionsPage extends StatefulWidget {
  const TermsAndConditionsPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TermsAndConditionsPageState();
  }
}

class _TermsAndConditionsPageState extends State<TermsAndConditionsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: lumoralAppBar(),
      body: SingleChildScrollView(
          child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Terms and conditions",
              style: TextStyle(fontSize: 38.pixelScale(context), fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _subtitle("Lumoral App Terms of Use"),
            _text(
              "Last Updated: 7.2.2024",
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 10),
            _text(
              """Welcome to Lumoral App ("App"). These Terms of Use ("Terms") govern your use of the App.""",
            ),
            _text(
                """In these Terms we, Koite Health Oy (Business ID 2918895-9), refer to ourselves as “Koite Health”, “us” or “we” and you as “you”."""),
            _text(
                "By accessing or using the App you agree to be bound by these Terms. We encourage you to read the Terms carefully. "),
            _text(
                "If you have any questions or concerns about these Terms, please contact us at info@koitehealth.com."),
            _subtitle("1. About the App and other terms"),
            _text(
                "1.1 Lumoral App is designed to assist you in using your Lumoral device and the related products you have ordered from us (together the “Device”). You can find more information on the use of the App together with the Device by following the instructions presented in the App. "),
            _text(
                "1.2 In addition to these Terms governing your use of the App, the Device and purchases made in Lumoral Store accessible via the App shall be subject to their applicable terms and conditions available at https://www.lumoral.com/pages/terms-and-conditions. "),
            _text(
                "1.3 Use of the App requires you to create an account and us to collect and process certain personal data on you. Processing of your personal data by us is governed by Koite Health Privacy Policy which can be found here: https://www.lumoral.com/policies/privacy-policy. If you wish to have access to your personal data or would like to use your other rights in accordance with the applicable laws, please follow the instructions set forth in Koite Health Privacy Policy."),
            _text(
                "1.4 Provision of the App may require us to engage certain third-party service providers such as payment processors. You agree to abide by the terms and conditions applicable to the services provided by such third parties. Please read carefully such third-party terms and conditions and privacy policies before using the respective service in question. Koite Health assumes no responsibilities regarding the use of such third-party services."),
            _subtitle("2. Intellectual property rights and license"),
            _text(
                "2.1 Koite Health and its licensors retain all rights, title, and interest in and to the App as well as the Device, including all related intellectual property rights. Further, all content presented in the App such as images, icons, photographs, graphics and texts (“Content”) are owned or licensed by Koite Health and protected under copyright and other intellectual property right laws. For the sake of clarity, references to the App in these Terms shall also include the Content."),
            _text(
                "2.2 Subject to your compliance with these Terms and any other applicable terms and conditions communicated to you regarding the Device or the App, Koite Health grants you a limited, non-exclusive, non-transferable, revocable license to use the App for its intended purpose in your personal non-commercial use. "),
            _text(
                "2.3 For the sake of clarity, you agree not to use the App for any purposes other than the rights granted in these Terms. You shall not at any time, directly or indirectly, and shall not permit any third-party to: (i) copy, modify, reproduce or create derivative works of the App or the Device, in whole or in part; (ii) transmit, publish, sell, license or distribute to any third parties, or exploit in any other way the App or the Device without the written consent of Koite Health; (iii) reverse engineer, disassemble, decompile, decode, adapt, or otherwise attempt to derive or gain access to the App or the Device, in whole or in part; or (iv) use the App or the Device in any manner or for any purpose that infringes, misappropriates, or otherwise violates any intellectual property right or other right of any person, or that otherwise violates any law, regulation or other legal requirement."),
            _text(
                "2.4 Except for the license identified above, nothing contained in these Terms shall be construed as granting or conferring, by implication, estoppel, or otherwise, any right, title, or interest to any intellectual property, including any (i) inventions (whether patentable or not in any country), patents, patent applications, invention disclosures, improvements, trade secrets, proprietary information, know how, information, or technical data; (ii) copyright protected works, copyright registrations, mask works, mask work registrations, or applications; (iii) trademarks, trademark registrations, service marks, logos, or applications therefore; (iv) trade secrets; or (v) any other tangible or intangible proprietary rights anywhere in the world."),
            _subtitle("3. Access to and use of the App"),
            _text(
                "3.1 In order to use the App you first have to create a user account. Please follow the instructions presented in the App to create the account. You may stop using the App and close your account at any time by doing so in the App or contacting us via info@koitehealth.com. Once you close your account your data will be deleted after the retention period communicated in Koite Health Privacy Policy."),
            _text(
                "3.2 The App is subject to continuous development. Koite Health may modify and update the App at any time and in its sole discretion. You acknowledge and agree that at times the App may be inaccessible or inoperable for any reason whatsoever. Such inaccessibility may be caused, for example, by periodic maintenance procedures or equipment malfunctions."),
            _text(
                "3.3 Koite Health reserves the right to terminate or suspend your access to the App at any time for any reason. Further, we may temporarily suspend access to the App for security purposes, to prevent illegal or fraudulent activity, to comply with the requests of any public authority or to react to any violation of these Terms."),
            _text(
                "3.4 You must be at least 18 years old or have parental/guardian consent to use the App. By using the App, you represent and warrant that you meet these requirements."),
            _text(
                "3.5 You are responsible for ensuring that you have the necessary device, equipment and connections to access and use the App. Further, you are responsible for securing your own devices, equipment, services and any backups. You agree that Koite Health shall have no responsibility for any loss of data or other damage or loss suffered in connection with your use of the App."),
            _text(
                "3.6 You agree to treat any user credentials such as password given to you as confidential and to not disclose such credentials to any other person or entity. You acknowledge that such credentials are personal to you, and further agree not to provide any other person with access to the App or related services by using these credentials. You agree to notify Koite Health immediately of any unauthorized access to or use of your user information or any other breach of security related to the App or your credentials. Koite Health reserves the right to disable any credential at any time. Koite Health shall make commercially reasonable efforts to provide adequate support services for the App. However, we do not guarantee any service level, availability, or turnaround time of support services for the App."),
            _subtitle("4. Disclaimer and liability"),
            _text(
                "4.1 The App is not a medical device or substitute for professional medical advice, diagnosis, or treatment and it is not intended to diagnose, treat, cure or prevent any disease or medical condition. The App is for informational purposes only and cannot replace the services of healthcare professionals. Please consult a qualified healthcare professional for medical concerns. "),
            _text(
                "4.2 You use the App and the Device at your own risk. Koite Health does not guarantee that use of the App or the Device will achieve any particular result or effect. If you notice any negative effects following the use of the App or the Device, you should consult a doctor immediately. You should take advice from a qualified doctor or healthcare provider before using any device which may affect your health or changing any treatments for conditions. Do not attempt to disassemble, modify, adapt or destroy the App or Device."),
            _text(
                "4.3 The App is provided to you “as is” and “as available”. Koite Health does not guarantee that the App will be uninterrupted or free of errors or viruses. To the fullest extent permitted by the applicable law, Koite Health hereby disclaims any and all warranties regarding the App or the Device, whether express or implied, and including without limitation warranties of title, non-infringement, fitness for a particular purpose, availability, accuracy and reliability. To the extent permitted by the applicable laws, Koite Health shall not be liable for any direct, indirect, incidental, special, consequential, or punitive damages arising out of or related to these Terms or your use of the App or the Device."),
            _subtitle("5. General"),
            _text(
                "5.1 Koite Health shall have the right to assign its rights and obligations related to these Terms to a third party."),
            _text(
                "5.2 The invalidity or unenforceability of any provision in these terms shall not adversely affect the validity or enforceability of the remaining provisions."),
            _text(
                "5.3 Neither Koite Health’s failure nor your failure to enforce any rights set out in these Terms constitutes a waiver of such rights. Such failure shall in no way affect the right to later enforce such rights."),
            _text(
                "5.4 These Terms are governed by the laws of Finland without regard to its conflict of law provisions. Any dispute arising out of these Terms shall be resolved exclusively in the district court of Helsinki, Finland."),
            _text(
                "5.5 These Terms do not affect your statutory rights as a consumer, where applicable. Should you have a complaint based on the applicable consumer protection legislation, you also have the option to file a complaint via Consumer Disputes Board (www.kuluttajariita.fi) or the European Online Dispute Resolution Platform (https://ec.europa.eu/consumers/odr)."),
            const BottomPadding()
          ],
        ),
      )),
    );
  }

  Widget _subtitle(String text) => _text(text, style: const TextStyle(fontWeight: FontWeight.bold));

  Widget _text(String text, {TextStyle? style}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16.pixelScale(context),
            fontWeight: style?.fontWeight ?? FontWeight.w500,
            fontStyle: style?.fontStyle,
          ),
        ),
      );
}
