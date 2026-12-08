import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:lumoral_mobile_app/common/app_colors.dart';
import 'package:lumoral_mobile_app/graphql/lumoral/customer/customer_data.graphql.dart';
import 'package:lumoral_mobile_app/pages/timer/feedback_component.dart';
import 'package:lumoral_mobile_app/pages/timer/device_countdown_component.dart';
import 'package:lumoral_mobile_app/pages/timer/instruction_component.dart';
import 'package:lumoral_mobile_app/pages/timer/rinse_countdown_component.dart';
import 'package:lumoral_mobile_app/pages/timer/timer_component.dart';
import 'package:lumoral_mobile_app/pages/timer/treatment_done_component.dart';
import 'package:lumoral_mobile_app/providers/event_stream.dart';
import 'package:lumoral_mobile_app/providers/treatment_timer.dart';
import 'package:lumoral_mobile_app/services/lumoral_services/lumoral_api.dart';
import 'package:lumoral_mobile_app/utils/provider_selectors.dart';
import 'package:provider/provider.dart';

import '../../common/lumoral_app_bar.dart';

class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TimerPageState();
  }
}

class _TimerPageState extends State<TimerPage> {
  int _index = 0;
  PageController _controller = PageController();
  List<Widget> _items = [];
  Query$Customer$customer? _customer;
  Function()? _refetch;

  bool get _isDarkAppBar => _items.isNotEmpty && _index == (_items.length - 1);

  @override
  void initState() {
    context.read<EventStream>().on(EventType.popToParentScreen, (event) {
      if (event.metadata == "Timer") {
        Navigator.pop(context);
      }
    });
    super.initState();
  }

  void _nextCallback() {
    context.read<EventStream>().emit(const Event(EventType.removeInstructionOverlay));
    setState(() {
      _index += 1;
    });
    _controller.animateToPage(_index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
  }

  void _initItems() {
    final isFirstTreatment = _customer?.latestDoneTreatment == null;
    _items = [
      if (isFirstTreatment) RinseInstructionComponent(callback: _nextCallback),
      RinseCountdownComponent(callback: _nextCallback),
      if (isFirstTreatment) DeviceInstructionComponent(callback: _nextCallback),
      DeviceCountdownComponent(callback: _nextCallback),
      FeedbackComponent(customer: _customer, callback: _nextCallback),
      TreatmentDoneComponent(callback: () {
        context.read<TreatmentTimerController>().deviceTimer.reset();
        if (isFirstTreatment && _refetch != null) {
          _refetch!();
        }
        Navigator.pop(context);
      })
    ];
  }

  int _getInitialPage() {
    final rinseTimer = readRinseTimer(context);
    final deviceTimer = readDeviceTimer(context);
    final isFirstTreatment = _customer?.latestDoneTreatment == null;
    final isRinseSkippedOrCompleted = rinseTimer.isSkipped || rinseTimer.isCompleted;

    int page = _items.indexWhere((page) {
      if (rinseTimer.isActive) {
        return page is RinseCountdownComponent;
      }
      if (isRinseSkippedOrCompleted && deviceTimer.isIdle && isFirstTreatment) {
        return page is DeviceInstructionComponent;
      }
      if (isRinseSkippedOrCompleted && !deviceTimer.isCompleted) {
        return page is DeviceCountdownComponent;
      }
      if (deviceTimer.isCompleted) {
        return page is FeedbackComponent;
      }
      return false;
    });

    return page == -1 ? 0 : page;
  }

  void _init(QueryResult<Query$Customer> result, Function()? refetch) {
    _customer = result.parsedData?.customer;
    _refetch = refetch;
    _initItems();
    _index = _getInitialPage();
    _controller = PageController(initialPage: _index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkAppBar ? AppColors.purple : Colors.white,
      appBar: _appbar,
      body: SafeArea(
        child: GraphQLProvider(
          client: client,
          child: Query$Customer$Widget(
              options: Options$Query$Customer(fetchPolicy: FetchPolicy.cacheAndNetwork),
              builder: (result, {fetchMore, refetch}) {
                if (result.isLoading) {
                  return const Center(
                    child: CupertinoActivityIndicator(),
                  );
                }
                if (_items.isEmpty) {
                  _init(result, refetch);
                }
                return PageView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _controller,
                  itemBuilder: (item, index) {
                    return TimerComponent(
                      _items[index],
                      key: Key(index.toString()),
                    );
                  },
                  itemCount: _items.length,
                );
              }),
        ),
      ),
    );
  }

  Widget? _getLeadingWidget() {
    final isRinseActive =
        context.select<TreatmentTimerController?, bool>((value) => value?.rinseTimer.isActive ?? false);
    final isDeviceActive =
        context.select<TreatmentTimerController?, bool>((value) => value?.deviceTimer.isActive ?? false);
    final isDeviceCompleted =
        context.select<TreatmentTimerController?, bool>((value) => value?.deviceTimer.isCompleted ?? false);
    final isActive = isRinseActive || isDeviceActive;

    if (isDeviceCompleted) {
      return const Text('');
    }

    return IconButton(
        onPressed: () {
          context.read<EventStream>().emit(const Event(EventType.removeInstructionOverlay));
          if (isActive || _index == 0) {
            Navigator.pop(context);
          } else {
            setState(() {
              _index -= 1;
              _controller.animateToPage(_index, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
            });
          }
        },
        icon: isActive
            ? SvgPicture.asset(
                "assets/images/home_tab_bar_icon.svg",
              )
            : const Icon(Icons.arrow_back_ios, color: Colors.black));
  }

  AppBar get _appbar => _isDarkAppBar
      ? lumoralAppBar(
          actions: List.from([
            IconButton(
                iconSize: 30,
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.close))
          ]),
          leadingWidget: const Text(''),
          isDarkAppBar: true)
      : lumoralAppBar(leadingWidget: _getLeadingWidget());
}
