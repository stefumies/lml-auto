import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:provider/provider.dart';

class PopupContainerView extends StatefulWidget {
  final Widget contentWidget;
  final Color? backgroundColor;
  final MainAxisAlignment mainAxisAlignment;
  const PopupContainerView(this.contentWidget, this.backgroundColor, this.mainAxisAlignment, {super.key});

  @override
  State<StatefulWidget> createState() {
    return _PopupContainerViewState();
  }
}

class _PopupContainerViewState extends State<PopupContainerView> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _animation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 300,
      ),
    );

    _animationController.addListener(() {
      setState(() {});
    });

    if (widget.mainAxisAlignment == MainAxisAlignment.center) {
      _animation = Tween<Offset>(begin: const Offset(0, 2), end: Offset.zero)
          .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
    } else if (widget.mainAxisAlignment == MainAxisAlignment.end) {
      _animation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
          .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
    } else if (widget.mainAxisAlignment == MainAxisAlignment.start) {
      _animation = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
          .animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
    }
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(_animationController);
    _animationController.forward();
  }

  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<EventStream>().emit(const Event(EventType.dismissPopup));
      },
      child: Stack(
        children: [
          if (widget.backgroundColor != Colors.transparent)
            FadeTransition(opacity: _opacityAnimation, child: Container(color: widget.backgroundColor)),
          widget.mainAxisAlignment == MainAxisAlignment.end ? _content : SafeArea(child: _content)
        ],
      ),
    );
  }

  Widget get _content => Column(
        mainAxisAlignment: widget.mainAxisAlignment,
        children: [
          SlideTransition(
              position: _animation,
              child: GestureDetector(
                onTap: () {},
                child: widget.contentWidget,
              ))
        ],
      );
}
