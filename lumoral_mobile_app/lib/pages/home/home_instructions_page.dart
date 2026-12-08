import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/common/bottom_padding.dart';
import 'package:lumoral_mobile_app/common/lumoral_app_bar.dart';
import 'package:lumoral_mobile_app/common/lumoral_web_view.dart';
import 'package:lumoral_mobile_app/pages/video/video_popup.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';
import 'package:lumoral_mobile_app/utils/web_resources.dart';
import 'package:provider/provider.dart';

class HomeInstructionsPage extends StatefulWidget {
  const HomeInstructionsPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeInstructionsState();
  }
}

class _HomeInstructionsState extends State<HomeInstructionsPage> {
  late List<_Instruction> instructions;
  late List<_Question> questions;
  late _Question frequentlyAskedQuestions;

  void _init() {
    final localize = getAppLocalizations(context);
    instructions = List<_Instruction>.from([
      _Instruction(
          "instructions_1", "instructions_phase_1", [localize.dissolveALumorinseTablet, localize.rinseYourMouth]),
      _Instruction("instructions_2", "instructions_phase_2", [
        localize.putTheLumoralDeviceComfortablyInPlace,
        localize.pressTheButtonOnTheCableAndStartTheTimer,
        localize.keepTheDeviceInYourMouth
      ]),
      _Instruction("instructions_3", "instructions_phase_3",
          [localize.washYourTeethThoroughly, localize.rinseTheDeviceWithWater])
    ]);

    questions = List<_Question>.from([
      _Question(
        localize.howDoIUseTheLumorinseTablets,
        _AnswerText(
          child: Text(localize.firstDissolveOneLumorinseTablet,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ),
      _Question(
        localize.canIRinseMyMouth,
        _AnswerText(
          child: Text(localize.doNotRinseYourMouth, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ),
      _Question(
        localize.howDoIUseTheLumoralDevice,
        _AnswerText(
          child: Column(
            children: [
              Text(localize.firstAttachTheMouthpiecesCable,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(color: AppColors.lightBlue2),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(localize.noteDoNotPressTheButtonOnThePowerSupply,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, fontStyle: FontStyle.italic)),
                ),
              ),
              const SizedBox(height: 12),
              Text(localize.keepTheDeviceInYourMouthFor10Minutes,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(color: AppColors.lightBlue2),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(localize.noteDoNotPlugTheMouthpieceIntoThePowerSupplyWhileNotInUse,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, fontStyle: FontStyle.italic)),
                ),
              ),
            ],
          ),
        ),
      ),
      _Question(
        localize.whatShouldIDoAfterUsingTheDevice,
        _AnswerText(
          child: Text(localize.afterTheTreatmentBrushYourTeethThoroughly,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ),
      _Question(
        localize.canIWashTheDevice,
        _AnswerText(
          child: Text(localize.yesYouCanRinseTheMouthpieceWithWater,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ),
    ]);

    frequentlyAskedQuestions =
        _Question(localize.frequentlyAskedQuestions, _AnswerLink(getFrequentlyAskedUrl(context)));
  }

  @override
  void didChangeDependencies() {
    _init();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: lumoralAppBar(), body: _body);
  }

  Widget get _body => CustomScrollView(
        slivers: [
          lumoralSilverAppBar(getAppLocalizations(context).instructions),
          SliverToBoxAdapter(
              child: Container(
            color: Colors.white,
            child: Padding(padding: const EdgeInsets.all(22), child: _InstructionsList(instructions)),
          )),
          SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(22), child: _QuestionsComponent(questions))),
          SliverToBoxAdapter(
              child:
                  Padding(padding: const EdgeInsets.all(22), child: _QuestionsComponent([frequentlyAskedQuestions]))),
          const SliverBottomPadding()
        ],
      );
}

class _Instruction {
  final String imageAssetName;
  final String videoAssetName;
  final List<String> steps;

  _Instruction(this.imageAssetName, this.videoAssetName, this.steps);
}

class _InstructionsList extends StatelessWidget {
  final List<_Instruction> instructions;

  const _InstructionsList(this.instructions);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 32,
      children: [
        for (_Instruction instruction in instructions)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                  height: MediaQuery.of(context).size.width * 0.4,
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: Stack(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.width * 0.35,
                        width: MediaQuery.of(context).size.width * 0.35,
                        child: Image.asset("assets/images/${instruction.imageAssetName}.png"),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<EventStream>().emit(Event(EventType.presentPopup,
                                metadata: VideoPopup(assetName: instruction.videoAssetName)));
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size.zero,
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(5),
                            backgroundColor: AppColors.lightPurple,
                          ),
                          child: const Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 25,
                          ),
                        ),
                      )
                    ],
                  )),
              const SizedBox(width: 11),
              Flexible(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int index = 0; index < instruction.steps.length; index++)
                      Padding(
                        padding: EdgeInsets.only(bottom: index == instruction.steps.length - 1 ? 0 : 16),
                        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(color: AppColors.gray2, width: 2),
                            ),
                            child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                child: Text(
                                  (index + 1).toString(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.gray3),
                                )),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(instruction.steps[index],
                                  style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)))
                        ]),
                      ),
                  ],
                ),
              )
            ],
          ),
      ],
    );
  }
}

class _Question {
  final String question;
  final _Answer answer;

  _Question(this.question, this.answer);
}

class _Answer {}

class _AnswerLink implements _Answer {
  final String link;

  _AnswerLink(this.link);
}

class _AnswerText implements _Answer {
  final Widget child;

  _AnswerText({required this.child});
}

class _QuestionsComponent extends StatelessWidget {
  final List<_Question> questions;

  const _QuestionsComponent(this.questions);
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(20))),
      child: Column(children: [
        for (_Question question in questions)
          Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.black,
              ),
              unselectedWidgetColor: Colors.black,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
            ),
            child: _tile(question, questions.last == question, context),
          )
      ]),
    );
  }

  Widget _tile(_Question question, bool isLast, context) {
    ShapeBorder border = isLast ? const Border() : Border(bottom: BorderSide(color: AppColors.dividerGrey));
    if (question.answer is _AnswerLink) {
      return ExpansionTile(
        onExpansionChanged: (value) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LumoralWebView((question.answer as _AnswerLink).link),
            ),
          );
        },
        collapsedShape: border,
        shape: border,
        trailing: SvgPicture.asset("assets/images/external_link.svg"),
        title: Text(question.question,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
      );
    } else {
      return ExpansionTile(
          collapsedShape: border,
          shape: border,
          title: Text(question.question,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: (question.answer as _AnswerText).child,
              ),
            )
          ]);
    }
  }
}
