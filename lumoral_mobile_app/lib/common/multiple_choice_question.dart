import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/common/text_fields.dart';
import 'package:lumoral_mobile_app/common/checkbox.dart';
import 'package:lumoral_mobile_app/utils/localize.dart';

class MultipleChoiceQuestion extends StatefulWidget {
  final String title;
  final List<String> options;
  final bool supportsOther;
  final Function(List<String>) onSelectionChange;

  const MultipleChoiceQuestion(this.title, this.options, this.supportsOther, this.onSelectionChange, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _MultipleChoiceQuestionState();
  }
}

class _MultipleChoiceQuestionState extends State<MultipleChoiceQuestion> {
  // storing selecteds as key-value pairs helps to avoid the issue of user typing one of the options in the Other field
  Map<String, String> selecteds = {};
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        if (_controller.text.isNotEmpty) {
          selecteds["other"] = _controller.text;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        for (String val in widget.options)
          Padding(
            padding: const EdgeInsets.only(top: 17),
            child: AppCheckbox(
              isSelected: selecteds.keys.contains(val),
              onChanged: (_) {
                setState(() {
                  if (selecteds.keys.contains(val)) {
                    selecteds.remove(val);
                  } else {
                    selecteds[val] = val;
                  }
                  widget.onSelectionChange(selecteds.values.where((element) => element.isEmpty == false).toList());
                });
              },
              child: AppCheckbox.text(val),
            ),
          ),
        if (widget.supportsOther) const SizedBox(height: 12),
        if (widget.supportsOther)
          AppCheckbox(
            isSelected: selecteds.keys.contains("other"),
            onChanged: (value) {
              setState(() {
                if (value == true) {
                  selecteds["other"] = "";
                } else {
                  selecteds.remove("other");
                  _controller.clear();
                }
              });
            },
            child: Expanded(
              child: LumoralTextField.custom(getAppLocalizations(context).other, _controller),
            ),
          ),
      ],
    );
  }
}
