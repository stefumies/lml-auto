// import 'package:flutter/material.dart';
// import 'package:flutter_blue_plus/flutter_blue_plus.dart';

// class LumoralDevice with ChangeNotifier {
//   String? deviceId;
//   BluetoothDevice? device;
//   BluetoothService? service;

//   String _logs = "";
//   int _lastFetchedIndex = 0;
//   int _indexBeingFetched = 0;
//   bool _isInitial = true;

//   update(String deviceId) {
//     this.deviceId = deviceId;
//   }

//   findUserDevice() {
//     Future.delayed(Duration.zero, () async {
//       await FlutterBluePlus.adapterState
//           .map((s) {
//             return s;
//           })
//           .where((s) => s == BluetoothAdapterState.on)
//           .first;

//       FlutterBluePlus.scanResults.listen((results) {
//         for (ScanResult r in results) {
//           if (r.device.remoteId.str == deviceId) {
//             device = r.device;
//             notifyListeners();
//           }
//         }
//       }, onError: (error) {
//         print(error);
//       });

//       await FlutterBluePlus.startScan();
//     });
//   }

//   connectToUserDevice() async {
//     if (device == null) {
//       return;
//     }
//     await FlutterBluePlus.stopScan();
//     device!.connectionState.listen((BluetoothConnectionState state) async {
//       print(state);
//       if (state == BluetoothConnectionState.connected) {
//         List<BluetoothService> services = await device!.discoverServices();
//         service = services.firstWhere((element) =>
//             element.characteristics
//                 .where((element) => element.properties.notify == true)
//                 .isNotEmpty &&
//             element.characteristics
//                 .where((element) =>
//                     element.properties.writeWithoutResponse == true)
//                 .isNotEmpty);
//         notifyListeners();
//       }
//     });

//     await device!.connect();
//   }

//   sendLogs() {
//     if (device == null || service == null) {
//       return;
//     }

//     BluetoothCharacteristic rxCharacteristics = service!.characteristics
//         .firstWhere((element) => element.properties.notify == true);
//     BluetoothCharacteristic txCharacteristics = service!.characteristics
//         .firstWhere(
//             (element) => element.properties.writeWithoutResponse == true);

//     Future.delayed(Duration.zero, () async {
//       rxCharacteristics.onValueReceived.listen((value) {
//         String logs = "$_logs${String.fromCharCodes(value)}";
//         int remaining = _parseRemainingRecords(logs);
//         int lastFetched = _parseLastFetched(logs);
//         if (lastFetched == 0 && remaining != 0 && _isInitial) {
//           _lastFetchedIndex = remaining;
//           _isInitial = false;
//         } else {
//           _lastFetchedIndex = lastFetched;
//         }
//         _logs = logs;

//         Future.delayed(Duration.zero, () async {
//           await _getNextRecord(txCharacteristics);
//         });
//       });
//     });
//   }

//   _getNextRecord(BluetoothCharacteristic txCharacteristics) async {
//     if (_lastFetchedIndex == 0) {
//       // all the logs are received
//       _uploadLogs();
//       return;
//     }
//     int index = _lastFetchedIndex - 1;
//     if (index == _lastFetchedIndex || index == _indexBeingFetched) {
//       return;
//     }
//     _indexBeingFetched = index;
//     await Future.delayed(Duration.zero, () async {
//       await txCharacteristics.write("MR $index\n".codeUnits,
//           withoutResponse: true);
//     });
//   }

//   int _parseLastFetched(String logs) {
//     if (logs.isEmpty) {
//       return 0;
//     }
//     List<String> mrLines =
//         logs.split("\n").where((element) => element.startsWith("MR")).toList();
//     if (mrLines.isEmpty) {
//       return 0;
//     }
//     List<String> mrComps = mrLines[mrLines.length - 1].split(" ");
//     if (mrComps.isEmpty) {
//       return 0;
//     }
//     return int.tryParse(mrComps[1]) ?? 0;
//   }

//   int _parseRemainingRecords(String logs) {
//     if (logs.isEmpty) {
//       return 0;
//     }
//     List<String> mqLines =
//         logs.split("\n").where((element) => element.startsWith("MQ")).toList();
//     if (mqLines.isEmpty) {
//       return 0;
//     }
//     List<String> mqComps = mqLines[mqLines.length - 1].split(" ");
//     if (mqComps.isEmpty) {
//       return 0;
//     }
//     return int.tryParse(mqComps[1]) ?? 0;
//   }

//   _uploadLogs() {}
// }
