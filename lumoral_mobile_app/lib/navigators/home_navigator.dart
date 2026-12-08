import 'package:flutter/material.dart';
import 'package:lumoral_mobile_app/pages/home/home_instructions_page.dart';
import 'package:lumoral_mobile_app/pages/home/home_page.dart';
import 'package:lumoral_mobile_app/pages/home/home_schedule_page.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:provider/provider.dart';

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeNavigatorState();
  }
}

class _HomeNavigatorState extends State<HomeNavigator> {
  bool _showInstructions = false;
  bool _showSchedule = false;
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  void _onShowScheduleEvent() {
    if (mounted) {
      Future.delayed(const Duration(milliseconds: 200), () => setState(() => _showSchedule = true));
    }
  }

  @override
  void initState() {
    context.read<EventStream>().on(EventType.showSchedule, (_) => _onShowScheduleEvent());
    context.read<EventStream>().on(EventType.popToRoot, (event) {
      if (event.metadata == "Home") {
        _showInstructions = false;
        _showSchedule = false;
        _navigatorKey.currentState?.popUntil((route) => route.settings.name == "HomePage");
      }
    });
    context.read<EventStream>().on(EventType.popToParentScreen, (event) {
      if (event.metadata == "Home" && _navigatorKey.currentState?.canPop() == true) {
        _navigatorKey.currentState!.pop();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Navigator(
          key: _navigatorKey,
          pages: [
            MaterialPage(
                name: "HomePage",
                child: HomePage(() {
                  setState(() {
                    _showInstructions = true;
                  });
                }, () {
                  setState(() {
                    _showSchedule = true;
                  });
                }),
                key: const ValueKey("HomePage")),
            if (_showInstructions)
              const MaterialPage(child: HomeInstructionsPage(), key: ValueKey("HomeInstructionsPage")),
            if (_showSchedule) const MaterialPage(child: HomeSchedulePage(), key: ValueKey("HomeSchedulePage")),
          ],
          onDidRemovePage: (Page page) {
            if (_showInstructions) {
              _showInstructions = false;
            }
            if (_showSchedule) {
              _showSchedule = false;
            }
          }),
    ]);
  }
}
