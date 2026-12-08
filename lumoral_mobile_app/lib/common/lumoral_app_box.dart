import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LumoralAppBox extends StatelessWidget {
  final String? title;
  final Widget content;
  final bool isLoading;
  final EdgeInsets? padding;

  const LumoralAppBox(this.title, this.isLoading, this.content, {super.key, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(boxShadow: [
        lumoralBoxShadow,
      ]),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(22),
        child: isLoading
            ? const CupertinoActivityIndicator()
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (title != null)
                  Text(title!, style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w700)),
                if (title != null) const SizedBox(height: 16),
                Container(
                    decoration:
                        const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(16))),
                    child: content),
              ]),
      ),
    );
  }
}

BoxShadow get lumoralBoxShadow => const BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.05),
      offset: Offset(0, 20),
      blurRadius: 40,
      spreadRadius: 0,
    );
