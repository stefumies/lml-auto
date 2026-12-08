import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/pages/timer/inactive_slider_thumb_shape.dart';
import 'package:lumoral_mobile_app/common/slider/square_slider_thumb_shape.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/customer_treatments.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schedule/treatment_feedback_questions.graphql.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/schema/schema.graphql.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';

class SlidersController {
  List<Query$Treatments$customer$treatments$feedback>? prefilled;
  Map<String, dynamic> response = {};
  SlidersController(this.prefilled);
}

class Sliders extends StatefulWidget {
  final bool isActive;
  final SlidersController controller;
  const Sliders({super.key, required this.controller, this.isActive = true});

  @override
  State<StatefulWidget> createState() {
    return _SlidersState();
  }
}

class _SlidersState extends State<Sliders> {
  final double _sliderMin = 0;
  double _sliderMax = 10;

  @override
  void initState() {
    // Adding one more when the feedback is not active so the thumbShape
    // does not overlap the _sliderMax text
    _sliderMax = widget.isActive ? 10 : 11;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
      client: client,
      child: Query$TreatmentFeedbackQuestions$Widget(
          options: Options$Query$TreatmentFeedbackQuestions(
              fetchPolicy: FetchPolicy.cacheAndNetwork,
              onComplete: (p0, p1) {
                widget.controller.prefilled?.forEach((element) {
                  widget.controller.response[element.question.id] = element.response;
                });
                if (widget.controller.response.isEmpty && p1?.treatmentFeedbackQuestions.isEmpty == false) {
                  for (Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions feedback
                      in p1!.treatmentFeedbackQuestions) {
                    if (feedback.expectedType == Enum$TreatmentFeedbackQuestionExpectedType.INTEGER) {
                      widget.controller.response[feedback.id] = 5;
                    } else if (feedback.expectedType == Enum$TreatmentFeedbackQuestionExpectedType.BOOLEAN) {
                      widget.controller.response[feedback.id] = false;
                    }
                  }
                }
              }),
          builder: (result, {fetchMore, refetch}) {
            if (result.isConcrete && widget.controller.response.isEmpty == false) {
              return Column(
                children: [
                  for (Query$TreatmentFeedbackQuestions$treatmentFeedbackQuestions feedback
                      in result.parsedData!.treatmentFeedbackQuestions)
                    if (feedback.expectedType == Enum$TreatmentFeedbackQuestionExpectedType.INTEGER)
                      _getSlider(
                          label: feedback.text,
                          value: widget.controller.response[feedback.id]!.toDouble(),
                          onChanged: (value) {
                            setState(() {
                              widget.controller.response[feedback.id] = value.toInt();
                            });
                          })
                    else if (feedback.expectedType == Enum$TreatmentFeedbackQuestionExpectedType.BOOLEAN)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(feedback.text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                          CupertinoSwitch(
                              activeTrackColor: AppColors.lightPurple,
                              value: widget.controller.response[feedback.id],
                              onChanged: (val) {
                                setState(() {
                                  widget.controller.response[feedback.id] = val;
                                });
                              }),
                        ],
                      ),
                ],
              );
            } else {
              return const CupertinoActivityIndicator();
            }
          }),
    );
  }

  Widget _getSlider({required String label, required double value, required void Function(double) onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "${_sliderMin.toInt() + 1}",
                style: TextStyle(color: AppColors.gray4),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: SliderTheme(
                data: SliderThemeData(
                  trackShape: const RectangularSliderTrackShape(),
                  thumbShape: widget.isActive
                      ? SquareSliderThumbShape()
                      : InactiveSliderThumbShape(
                          thumbHeight: 50,
                          min: _sliderMin,
                          max: _sliderMax,
                          thumbRadius: 30,
                        ),
                  activeTrackColor: AppColors.gray4,
                  inactiveTrackColor: AppColors.gray4,
                  activeTickMarkColor: AppColors.gray4,
                  inactiveTickMarkColor: AppColors.gray4,
                  overlayColor: Colors.transparent,
                  valueIndicatorColor: AppColors.lightPurple,
                  valueIndicatorShape: const RectangularSliderValueIndicatorShape(),
                ),
                child: Slider(
                  value: value,
                  onChanged: onChanged,
                  min: _sliderMin,
                  max: _sliderMax,
                  divisions: (_sliderMax - _sliderMin).toInt(),
                  label: value.round() == 0 ? "1" : value.round().toString(),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text("${(_sliderMax == 10 ? _sliderMax : 10).toInt()}", style: TextStyle(color: AppColors.gray4)),
            ),
          ],
        ),
      ],
    );
  }
}
