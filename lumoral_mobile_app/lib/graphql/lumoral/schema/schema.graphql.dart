class Input$CustomerCreateInput {
  factory Input$CustomerCreateInput({
    required bool acceptsMarketing,
    required bool agreedsTermsAndConditions,
    String? deviceSerialNumber,
    required String email,
    required String fullName,
    Enum$LanguageCode? languageCode,
    required String password,
    required List<String> reasonOfPurchase,
    required String timeZone,
  }) =>
      Input$CustomerCreateInput._({
        r'acceptsMarketing': acceptsMarketing,
        r'agreedsTermsAndConditions': agreedsTermsAndConditions,
        if (deviceSerialNumber != null)
          r'deviceSerialNumber': deviceSerialNumber,
        r'email': email,
        r'fullName': fullName,
        if (languageCode != null) r'languageCode': languageCode,
        r'password': password,
        r'reasonOfPurchase': reasonOfPurchase,
        r'timeZone': timeZone,
      });

  Input$CustomerCreateInput._(this._$data);

  factory Input$CustomerCreateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$acceptsMarketing = data['acceptsMarketing'];
    result$data['acceptsMarketing'] = (l$acceptsMarketing as bool);
    final l$agreedsTermsAndConditions = data['agreedsTermsAndConditions'];
    result$data['agreedsTermsAndConditions'] =
        (l$agreedsTermsAndConditions as bool);
    if (data.containsKey('deviceSerialNumber')) {
      final l$deviceSerialNumber = data['deviceSerialNumber'];
      result$data['deviceSerialNumber'] = (l$deviceSerialNumber as String?);
    }
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$fullName = data['fullName'];
    result$data['fullName'] = (l$fullName as String);
    if (data.containsKey('languageCode')) {
      final l$languageCode = data['languageCode'];
      result$data['languageCode'] = l$languageCode == null
          ? null
          : fromJson$Enum$LanguageCode((l$languageCode as String));
    }
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    final l$reasonOfPurchase = data['reasonOfPurchase'];
    result$data['reasonOfPurchase'] = (l$reasonOfPurchase as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    final l$timeZone = data['timeZone'];
    result$data['timeZone'] = (l$timeZone as String);
    return Input$CustomerCreateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool get acceptsMarketing => (_$data['acceptsMarketing'] as bool);

  bool get agreedsTermsAndConditions =>
      (_$data['agreedsTermsAndConditions'] as bool);

  String? get deviceSerialNumber => (_$data['deviceSerialNumber'] as String?);

  String get email => (_$data['email'] as String);

  String get fullName => (_$data['fullName'] as String);

  Enum$LanguageCode? get languageCode =>
      (_$data['languageCode'] as Enum$LanguageCode?);

  String get password => (_$data['password'] as String);

  List<String> get reasonOfPurchase =>
      (_$data['reasonOfPurchase'] as List<String>);

  String get timeZone => (_$data['timeZone'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$acceptsMarketing = acceptsMarketing;
    result$data['acceptsMarketing'] = l$acceptsMarketing;
    final l$agreedsTermsAndConditions = agreedsTermsAndConditions;
    result$data['agreedsTermsAndConditions'] = l$agreedsTermsAndConditions;
    if (_$data.containsKey('deviceSerialNumber')) {
      final l$deviceSerialNumber = deviceSerialNumber;
      result$data['deviceSerialNumber'] = l$deviceSerialNumber;
    }
    final l$email = email;
    result$data['email'] = l$email;
    final l$fullName = fullName;
    result$data['fullName'] = l$fullName;
    if (_$data.containsKey('languageCode')) {
      final l$languageCode = languageCode;
      result$data['languageCode'] = l$languageCode == null
          ? null
          : toJson$Enum$LanguageCode(l$languageCode);
    }
    final l$password = password;
    result$data['password'] = l$password;
    final l$reasonOfPurchase = reasonOfPurchase;
    result$data['reasonOfPurchase'] = l$reasonOfPurchase.map((e) => e).toList();
    final l$timeZone = timeZone;
    result$data['timeZone'] = l$timeZone;
    return result$data;
  }

  CopyWith$Input$CustomerCreateInput<Input$CustomerCreateInput> get copyWith =>
      CopyWith$Input$CustomerCreateInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CustomerCreateInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$acceptsMarketing = acceptsMarketing;
    final lOther$acceptsMarketing = other.acceptsMarketing;
    if (l$acceptsMarketing != lOther$acceptsMarketing) {
      return false;
    }
    final l$agreedsTermsAndConditions = agreedsTermsAndConditions;
    final lOther$agreedsTermsAndConditions = other.agreedsTermsAndConditions;
    if (l$agreedsTermsAndConditions != lOther$agreedsTermsAndConditions) {
      return false;
    }
    final l$deviceSerialNumber = deviceSerialNumber;
    final lOther$deviceSerialNumber = other.deviceSerialNumber;
    if (_$data.containsKey('deviceSerialNumber') !=
        other._$data.containsKey('deviceSerialNumber')) {
      return false;
    }
    if (l$deviceSerialNumber != lOther$deviceSerialNumber) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (_$data.containsKey('languageCode') !=
        other._$data.containsKey('languageCode')) {
      return false;
    }
    if (l$languageCode != lOther$languageCode) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$reasonOfPurchase = reasonOfPurchase;
    final lOther$reasonOfPurchase = other.reasonOfPurchase;
    if (l$reasonOfPurchase.length != lOther$reasonOfPurchase.length) {
      return false;
    }
    for (int i = 0; i < l$reasonOfPurchase.length; i++) {
      final l$reasonOfPurchase$entry = l$reasonOfPurchase[i];
      final lOther$reasonOfPurchase$entry = lOther$reasonOfPurchase[i];
      if (l$reasonOfPurchase$entry != lOther$reasonOfPurchase$entry) {
        return false;
      }
    }
    final l$timeZone = timeZone;
    final lOther$timeZone = other.timeZone;
    if (l$timeZone != lOther$timeZone) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$acceptsMarketing = acceptsMarketing;
    final l$agreedsTermsAndConditions = agreedsTermsAndConditions;
    final l$deviceSerialNumber = deviceSerialNumber;
    final l$email = email;
    final l$fullName = fullName;
    final l$languageCode = languageCode;
    final l$password = password;
    final l$reasonOfPurchase = reasonOfPurchase;
    final l$timeZone = timeZone;
    return Object.hashAll([
      l$acceptsMarketing,
      l$agreedsTermsAndConditions,
      _$data.containsKey('deviceSerialNumber')
          ? l$deviceSerialNumber
          : const {},
      l$email,
      l$fullName,
      _$data.containsKey('languageCode') ? l$languageCode : const {},
      l$password,
      Object.hashAll(l$reasonOfPurchase.map((v) => v)),
      l$timeZone,
    ]);
  }
}

abstract class CopyWith$Input$CustomerCreateInput<TRes> {
  factory CopyWith$Input$CustomerCreateInput(
    Input$CustomerCreateInput instance,
    TRes Function(Input$CustomerCreateInput) then,
  ) = _CopyWithImpl$Input$CustomerCreateInput;

  factory CopyWith$Input$CustomerCreateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CustomerCreateInput;

  TRes call({
    bool? acceptsMarketing,
    bool? agreedsTermsAndConditions,
    String? deviceSerialNumber,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    String? password,
    List<String>? reasonOfPurchase,
    String? timeZone,
  });
}

class _CopyWithImpl$Input$CustomerCreateInput<TRes>
    implements CopyWith$Input$CustomerCreateInput<TRes> {
  _CopyWithImpl$Input$CustomerCreateInput(
    this._instance,
    this._then,
  );

  final Input$CustomerCreateInput _instance;

  final TRes Function(Input$CustomerCreateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? acceptsMarketing = _undefined,
    Object? agreedsTermsAndConditions = _undefined,
    Object? deviceSerialNumber = _undefined,
    Object? email = _undefined,
    Object? fullName = _undefined,
    Object? languageCode = _undefined,
    Object? password = _undefined,
    Object? reasonOfPurchase = _undefined,
    Object? timeZone = _undefined,
  }) =>
      _then(Input$CustomerCreateInput._({
        ..._instance._$data,
        if (acceptsMarketing != _undefined && acceptsMarketing != null)
          'acceptsMarketing': (acceptsMarketing as bool),
        if (agreedsTermsAndConditions != _undefined &&
            agreedsTermsAndConditions != null)
          'agreedsTermsAndConditions': (agreedsTermsAndConditions as bool),
        if (deviceSerialNumber != _undefined)
          'deviceSerialNumber': (deviceSerialNumber as String?),
        if (email != _undefined && email != null) 'email': (email as String),
        if (fullName != _undefined && fullName != null)
          'fullName': (fullName as String),
        if (languageCode != _undefined)
          'languageCode': (languageCode as Enum$LanguageCode?),
        if (password != _undefined && password != null)
          'password': (password as String),
        if (reasonOfPurchase != _undefined && reasonOfPurchase != null)
          'reasonOfPurchase': (reasonOfPurchase as List<String>),
        if (timeZone != _undefined && timeZone != null)
          'timeZone': (timeZone as String),
      }));
}

class _CopyWithStubImpl$Input$CustomerCreateInput<TRes>
    implements CopyWith$Input$CustomerCreateInput<TRes> {
  _CopyWithStubImpl$Input$CustomerCreateInput(this._res);

  TRes _res;

  call({
    bool? acceptsMarketing,
    bool? agreedsTermsAndConditions,
    String? deviceSerialNumber,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    String? password,
    List<String>? reasonOfPurchase,
    String? timeZone,
  }) =>
      _res;
}

class Input$CustomerDeleteInput {
  factory Input$CustomerDeleteInput({required String authProviderId}) =>
      Input$CustomerDeleteInput._({
        r'authProviderId': authProviderId,
      });

  Input$CustomerDeleteInput._(this._$data);

  factory Input$CustomerDeleteInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$authProviderId = data['authProviderId'];
    result$data['authProviderId'] = (l$authProviderId as String);
    return Input$CustomerDeleteInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get authProviderId => (_$data['authProviderId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$authProviderId = authProviderId;
    result$data['authProviderId'] = l$authProviderId;
    return result$data;
  }

  CopyWith$Input$CustomerDeleteInput<Input$CustomerDeleteInput> get copyWith =>
      CopyWith$Input$CustomerDeleteInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CustomerDeleteInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$authProviderId = authProviderId;
    final lOther$authProviderId = other.authProviderId;
    if (l$authProviderId != lOther$authProviderId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$authProviderId = authProviderId;
    return Object.hashAll([l$authProviderId]);
  }
}

abstract class CopyWith$Input$CustomerDeleteInput<TRes> {
  factory CopyWith$Input$CustomerDeleteInput(
    Input$CustomerDeleteInput instance,
    TRes Function(Input$CustomerDeleteInput) then,
  ) = _CopyWithImpl$Input$CustomerDeleteInput;

  factory CopyWith$Input$CustomerDeleteInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CustomerDeleteInput;

  TRes call({String? authProviderId});
}

class _CopyWithImpl$Input$CustomerDeleteInput<TRes>
    implements CopyWith$Input$CustomerDeleteInput<TRes> {
  _CopyWithImpl$Input$CustomerDeleteInput(
    this._instance,
    this._then,
  );

  final Input$CustomerDeleteInput _instance;

  final TRes Function(Input$CustomerDeleteInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? authProviderId = _undefined}) =>
      _then(Input$CustomerDeleteInput._({
        ..._instance._$data,
        if (authProviderId != _undefined && authProviderId != null)
          'authProviderId': (authProviderId as String),
      }));
}

class _CopyWithStubImpl$Input$CustomerDeleteInput<TRes>
    implements CopyWith$Input$CustomerDeleteInput<TRes> {
  _CopyWithStubImpl$Input$CustomerDeleteInput(this._res);

  TRes _res;

  call({String? authProviderId}) => _res;
}

class Input$CustomerUpdateInput {
  factory Input$CustomerUpdateInput({
    String? deviceSerialNumber,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    String? timeZone,
  }) =>
      Input$CustomerUpdateInput._({
        if (deviceSerialNumber != null)
          r'deviceSerialNumber': deviceSerialNumber,
        if (email != null) r'email': email,
        if (fullName != null) r'fullName': fullName,
        if (languageCode != null) r'languageCode': languageCode,
        if (timeZone != null) r'timeZone': timeZone,
      });

  Input$CustomerUpdateInput._(this._$data);

  factory Input$CustomerUpdateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('deviceSerialNumber')) {
      final l$deviceSerialNumber = data['deviceSerialNumber'];
      result$data['deviceSerialNumber'] = (l$deviceSerialNumber as String?);
    }
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('fullName')) {
      final l$fullName = data['fullName'];
      result$data['fullName'] = (l$fullName as String?);
    }
    if (data.containsKey('languageCode')) {
      final l$languageCode = data['languageCode'];
      result$data['languageCode'] = l$languageCode == null
          ? null
          : fromJson$Enum$LanguageCode((l$languageCode as String));
    }
    if (data.containsKey('timeZone')) {
      final l$timeZone = data['timeZone'];
      result$data['timeZone'] = (l$timeZone as String?);
    }
    return Input$CustomerUpdateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get deviceSerialNumber => (_$data['deviceSerialNumber'] as String?);

  String? get email => (_$data['email'] as String?);

  String? get fullName => (_$data['fullName'] as String?);

  Enum$LanguageCode? get languageCode =>
      (_$data['languageCode'] as Enum$LanguageCode?);

  String? get timeZone => (_$data['timeZone'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('deviceSerialNumber')) {
      final l$deviceSerialNumber = deviceSerialNumber;
      result$data['deviceSerialNumber'] = l$deviceSerialNumber;
    }
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('fullName')) {
      final l$fullName = fullName;
      result$data['fullName'] = l$fullName;
    }
    if (_$data.containsKey('languageCode')) {
      final l$languageCode = languageCode;
      result$data['languageCode'] = l$languageCode == null
          ? null
          : toJson$Enum$LanguageCode(l$languageCode);
    }
    if (_$data.containsKey('timeZone')) {
      final l$timeZone = timeZone;
      result$data['timeZone'] = l$timeZone;
    }
    return result$data;
  }

  CopyWith$Input$CustomerUpdateInput<Input$CustomerUpdateInput> get copyWith =>
      CopyWith$Input$CustomerUpdateInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CustomerUpdateInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deviceSerialNumber = deviceSerialNumber;
    final lOther$deviceSerialNumber = other.deviceSerialNumber;
    if (_$data.containsKey('deviceSerialNumber') !=
        other._$data.containsKey('deviceSerialNumber')) {
      return false;
    }
    if (l$deviceSerialNumber != lOther$deviceSerialNumber) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (_$data.containsKey('email') != other._$data.containsKey('email')) {
      return false;
    }
    if (l$email != lOther$email) {
      return false;
    }
    final l$fullName = fullName;
    final lOther$fullName = other.fullName;
    if (_$data.containsKey('fullName') !=
        other._$data.containsKey('fullName')) {
      return false;
    }
    if (l$fullName != lOther$fullName) {
      return false;
    }
    final l$languageCode = languageCode;
    final lOther$languageCode = other.languageCode;
    if (_$data.containsKey('languageCode') !=
        other._$data.containsKey('languageCode')) {
      return false;
    }
    if (l$languageCode != lOther$languageCode) {
      return false;
    }
    final l$timeZone = timeZone;
    final lOther$timeZone = other.timeZone;
    if (_$data.containsKey('timeZone') !=
        other._$data.containsKey('timeZone')) {
      return false;
    }
    if (l$timeZone != lOther$timeZone) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deviceSerialNumber = deviceSerialNumber;
    final l$email = email;
    final l$fullName = fullName;
    final l$languageCode = languageCode;
    final l$timeZone = timeZone;
    return Object.hashAll([
      _$data.containsKey('deviceSerialNumber')
          ? l$deviceSerialNumber
          : const {},
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('fullName') ? l$fullName : const {},
      _$data.containsKey('languageCode') ? l$languageCode : const {},
      _$data.containsKey('timeZone') ? l$timeZone : const {},
    ]);
  }
}

abstract class CopyWith$Input$CustomerUpdateInput<TRes> {
  factory CopyWith$Input$CustomerUpdateInput(
    Input$CustomerUpdateInput instance,
    TRes Function(Input$CustomerUpdateInput) then,
  ) = _CopyWithImpl$Input$CustomerUpdateInput;

  factory CopyWith$Input$CustomerUpdateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CustomerUpdateInput;

  TRes call({
    String? deviceSerialNumber,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    String? timeZone,
  });
}

class _CopyWithImpl$Input$CustomerUpdateInput<TRes>
    implements CopyWith$Input$CustomerUpdateInput<TRes> {
  _CopyWithImpl$Input$CustomerUpdateInput(
    this._instance,
    this._then,
  );

  final Input$CustomerUpdateInput _instance;

  final TRes Function(Input$CustomerUpdateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deviceSerialNumber = _undefined,
    Object? email = _undefined,
    Object? fullName = _undefined,
    Object? languageCode = _undefined,
    Object? timeZone = _undefined,
  }) =>
      _then(Input$CustomerUpdateInput._({
        ..._instance._$data,
        if (deviceSerialNumber != _undefined)
          'deviceSerialNumber': (deviceSerialNumber as String?),
        if (email != _undefined) 'email': (email as String?),
        if (fullName != _undefined) 'fullName': (fullName as String?),
        if (languageCode != _undefined)
          'languageCode': (languageCode as Enum$LanguageCode?),
        if (timeZone != _undefined) 'timeZone': (timeZone as String?),
      }));
}

class _CopyWithStubImpl$Input$CustomerUpdateInput<TRes>
    implements CopyWith$Input$CustomerUpdateInput<TRes> {
  _CopyWithStubImpl$Input$CustomerUpdateInput(this._res);

  TRes _res;

  call({
    String? deviceSerialNumber,
    String? email,
    String? fullName,
    Enum$LanguageCode? languageCode,
    String? timeZone,
  }) =>
      _res;
}

class Input$FeedbackStatInput {
  factory Input$FeedbackStatInput({required int last}) =>
      Input$FeedbackStatInput._({
        r'last': last,
      });

  Input$FeedbackStatInput._(this._$data);

  factory Input$FeedbackStatInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$last = data['last'];
    result$data['last'] = (l$last as int);
    return Input$FeedbackStatInput._(result$data);
  }

  Map<String, dynamic> _$data;

  int get last => (_$data['last'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$last = last;
    result$data['last'] = l$last;
    return result$data;
  }

  CopyWith$Input$FeedbackStatInput<Input$FeedbackStatInput> get copyWith =>
      CopyWith$Input$FeedbackStatInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$FeedbackStatInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$last = last;
    final lOther$last = other.last;
    if (l$last != lOther$last) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$last = last;
    return Object.hashAll([l$last]);
  }
}

abstract class CopyWith$Input$FeedbackStatInput<TRes> {
  factory CopyWith$Input$FeedbackStatInput(
    Input$FeedbackStatInput instance,
    TRes Function(Input$FeedbackStatInput) then,
  ) = _CopyWithImpl$Input$FeedbackStatInput;

  factory CopyWith$Input$FeedbackStatInput.stub(TRes res) =
      _CopyWithStubImpl$Input$FeedbackStatInput;

  TRes call({int? last});
}

class _CopyWithImpl$Input$FeedbackStatInput<TRes>
    implements CopyWith$Input$FeedbackStatInput<TRes> {
  _CopyWithImpl$Input$FeedbackStatInput(
    this._instance,
    this._then,
  );

  final Input$FeedbackStatInput _instance;

  final TRes Function(Input$FeedbackStatInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? last = _undefined}) => _then(Input$FeedbackStatInput._({
        ..._instance._$data,
        if (last != _undefined && last != null) 'last': (last as int),
      }));
}

class _CopyWithStubImpl$Input$FeedbackStatInput<TRes>
    implements CopyWith$Input$FeedbackStatInput<TRes> {
  _CopyWithStubImpl$Input$FeedbackStatInput(this._res);

  TRes _res;

  call({int? last}) => _res;
}

class Input$RescheduleInput {
  factory Input$RescheduleInput({
    required String currentDate,
    required String newDate,
  }) =>
      Input$RescheduleInput._({
        r'currentDate': currentDate,
        r'newDate': newDate,
      });

  Input$RescheduleInput._(this._$data);

  factory Input$RescheduleInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$currentDate = data['currentDate'];
    result$data['currentDate'] = (l$currentDate as String);
    final l$newDate = data['newDate'];
    result$data['newDate'] = (l$newDate as String);
    return Input$RescheduleInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get currentDate => (_$data['currentDate'] as String);

  String get newDate => (_$data['newDate'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$currentDate = currentDate;
    result$data['currentDate'] = l$currentDate;
    final l$newDate = newDate;
    result$data['newDate'] = l$newDate;
    return result$data;
  }

  CopyWith$Input$RescheduleInput<Input$RescheduleInput> get copyWith =>
      CopyWith$Input$RescheduleInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$RescheduleInput) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$currentDate = currentDate;
    final lOther$currentDate = other.currentDate;
    if (l$currentDate != lOther$currentDate) {
      return false;
    }
    final l$newDate = newDate;
    final lOther$newDate = other.newDate;
    if (l$newDate != lOther$newDate) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$currentDate = currentDate;
    final l$newDate = newDate;
    return Object.hashAll([
      l$currentDate,
      l$newDate,
    ]);
  }
}

abstract class CopyWith$Input$RescheduleInput<TRes> {
  factory CopyWith$Input$RescheduleInput(
    Input$RescheduleInput instance,
    TRes Function(Input$RescheduleInput) then,
  ) = _CopyWithImpl$Input$RescheduleInput;

  factory CopyWith$Input$RescheduleInput.stub(TRes res) =
      _CopyWithStubImpl$Input$RescheduleInput;

  TRes call({
    String? currentDate,
    String? newDate,
  });
}

class _CopyWithImpl$Input$RescheduleInput<TRes>
    implements CopyWith$Input$RescheduleInput<TRes> {
  _CopyWithImpl$Input$RescheduleInput(
    this._instance,
    this._then,
  );

  final Input$RescheduleInput _instance;

  final TRes Function(Input$RescheduleInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? currentDate = _undefined,
    Object? newDate = _undefined,
  }) =>
      _then(Input$RescheduleInput._({
        ..._instance._$data,
        if (currentDate != _undefined && currentDate != null)
          'currentDate': (currentDate as String),
        if (newDate != _undefined && newDate != null)
          'newDate': (newDate as String),
      }));
}

class _CopyWithStubImpl$Input$RescheduleInput<TRes>
    implements CopyWith$Input$RescheduleInput<TRes> {
  _CopyWithStubImpl$Input$RescheduleInput(this._res);

  TRes _res;

  call({
    String? currentDate,
    String? newDate,
  }) =>
      _res;
}

class Input$ScheduleDayWithTimeInput {
  factory Input$ScheduleDayWithTimeInput({
    required int dayOfWeek,
    required int hour,
    required int minute,
  }) =>
      Input$ScheduleDayWithTimeInput._({
        r'dayOfWeek': dayOfWeek,
        r'hour': hour,
        r'minute': minute,
      });

  Input$ScheduleDayWithTimeInput._(this._$data);

  factory Input$ScheduleDayWithTimeInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$dayOfWeek = data['dayOfWeek'];
    result$data['dayOfWeek'] = (l$dayOfWeek as int);
    final l$hour = data['hour'];
    result$data['hour'] = (l$hour as int);
    final l$minute = data['minute'];
    result$data['minute'] = (l$minute as int);
    return Input$ScheduleDayWithTimeInput._(result$data);
  }

  Map<String, dynamic> _$data;

  int get dayOfWeek => (_$data['dayOfWeek'] as int);

  int get hour => (_$data['hour'] as int);

  int get minute => (_$data['minute'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$dayOfWeek = dayOfWeek;
    result$data['dayOfWeek'] = l$dayOfWeek;
    final l$hour = hour;
    result$data['hour'] = l$hour;
    final l$minute = minute;
    result$data['minute'] = l$minute;
    return result$data;
  }

  CopyWith$Input$ScheduleDayWithTimeInput<Input$ScheduleDayWithTimeInput>
      get copyWith => CopyWith$Input$ScheduleDayWithTimeInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ScheduleDayWithTimeInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$dayOfWeek = dayOfWeek;
    final lOther$dayOfWeek = other.dayOfWeek;
    if (l$dayOfWeek != lOther$dayOfWeek) {
      return false;
    }
    final l$hour = hour;
    final lOther$hour = other.hour;
    if (l$hour != lOther$hour) {
      return false;
    }
    final l$minute = minute;
    final lOther$minute = other.minute;
    if (l$minute != lOther$minute) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$dayOfWeek = dayOfWeek;
    final l$hour = hour;
    final l$minute = minute;
    return Object.hashAll([
      l$dayOfWeek,
      l$hour,
      l$minute,
    ]);
  }
}

abstract class CopyWith$Input$ScheduleDayWithTimeInput<TRes> {
  factory CopyWith$Input$ScheduleDayWithTimeInput(
    Input$ScheduleDayWithTimeInput instance,
    TRes Function(Input$ScheduleDayWithTimeInput) then,
  ) = _CopyWithImpl$Input$ScheduleDayWithTimeInput;

  factory CopyWith$Input$ScheduleDayWithTimeInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ScheduleDayWithTimeInput;

  TRes call({
    int? dayOfWeek,
    int? hour,
    int? minute,
  });
}

class _CopyWithImpl$Input$ScheduleDayWithTimeInput<TRes>
    implements CopyWith$Input$ScheduleDayWithTimeInput<TRes> {
  _CopyWithImpl$Input$ScheduleDayWithTimeInput(
    this._instance,
    this._then,
  );

  final Input$ScheduleDayWithTimeInput _instance;

  final TRes Function(Input$ScheduleDayWithTimeInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dayOfWeek = _undefined,
    Object? hour = _undefined,
    Object? minute = _undefined,
  }) =>
      _then(Input$ScheduleDayWithTimeInput._({
        ..._instance._$data,
        if (dayOfWeek != _undefined && dayOfWeek != null)
          'dayOfWeek': (dayOfWeek as int),
        if (hour != _undefined && hour != null) 'hour': (hour as int),
        if (minute != _undefined && minute != null) 'minute': (minute as int),
      }));
}

class _CopyWithStubImpl$Input$ScheduleDayWithTimeInput<TRes>
    implements CopyWith$Input$ScheduleDayWithTimeInput<TRes> {
  _CopyWithStubImpl$Input$ScheduleDayWithTimeInput(this._res);

  TRes _res;

  call({
    int? dayOfWeek,
    int? hour,
    int? minute,
  }) =>
      _res;
}

class Input$ScheduleUpsertInput {
  factory Input$ScheduleUpsertInput(
          {required List<Input$ScheduleDayWithTimeInput> schedule}) =>
      Input$ScheduleUpsertInput._({
        r'schedule': schedule,
      });

  Input$ScheduleUpsertInput._(this._$data);

  factory Input$ScheduleUpsertInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$schedule = data['schedule'];
    result$data['schedule'] = (l$schedule as List<dynamic>)
        .map((e) => Input$ScheduleDayWithTimeInput.fromJson(
            (e as Map<String, dynamic>)))
        .toList();
    return Input$ScheduleUpsertInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$ScheduleDayWithTimeInput> get schedule =>
      (_$data['schedule'] as List<Input$ScheduleDayWithTimeInput>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$schedule = schedule;
    result$data['schedule'] = l$schedule.map((e) => e.toJson()).toList();
    return result$data;
  }

  CopyWith$Input$ScheduleUpsertInput<Input$ScheduleUpsertInput> get copyWith =>
      CopyWith$Input$ScheduleUpsertInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ScheduleUpsertInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$schedule = schedule;
    final lOther$schedule = other.schedule;
    if (l$schedule.length != lOther$schedule.length) {
      return false;
    }
    for (int i = 0; i < l$schedule.length; i++) {
      final l$schedule$entry = l$schedule[i];
      final lOther$schedule$entry = lOther$schedule[i];
      if (l$schedule$entry != lOther$schedule$entry) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode {
    final l$schedule = schedule;
    return Object.hashAll([Object.hashAll(l$schedule.map((v) => v))]);
  }
}

abstract class CopyWith$Input$ScheduleUpsertInput<TRes> {
  factory CopyWith$Input$ScheduleUpsertInput(
    Input$ScheduleUpsertInput instance,
    TRes Function(Input$ScheduleUpsertInput) then,
  ) = _CopyWithImpl$Input$ScheduleUpsertInput;

  factory CopyWith$Input$ScheduleUpsertInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ScheduleUpsertInput;

  TRes call({List<Input$ScheduleDayWithTimeInput>? schedule});
  TRes schedule(
      Iterable<Input$ScheduleDayWithTimeInput> Function(
              Iterable<
                  CopyWith$Input$ScheduleDayWithTimeInput<
                      Input$ScheduleDayWithTimeInput>>)
          _fn);
}

class _CopyWithImpl$Input$ScheduleUpsertInput<TRes>
    implements CopyWith$Input$ScheduleUpsertInput<TRes> {
  _CopyWithImpl$Input$ScheduleUpsertInput(
    this._instance,
    this._then,
  );

  final Input$ScheduleUpsertInput _instance;

  final TRes Function(Input$ScheduleUpsertInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? schedule = _undefined}) =>
      _then(Input$ScheduleUpsertInput._({
        ..._instance._$data,
        if (schedule != _undefined && schedule != null)
          'schedule': (schedule as List<Input$ScheduleDayWithTimeInput>),
      }));

  TRes schedule(
          Iterable<Input$ScheduleDayWithTimeInput> Function(
                  Iterable<
                      CopyWith$Input$ScheduleDayWithTimeInput<
                          Input$ScheduleDayWithTimeInput>>)
              _fn) =>
      call(
          schedule: _fn(_instance.schedule
              .map((e) => CopyWith$Input$ScheduleDayWithTimeInput(
                    e,
                    (i) => i,
                  ))).toList());
}

class _CopyWithStubImpl$Input$ScheduleUpsertInput<TRes>
    implements CopyWith$Input$ScheduleUpsertInput<TRes> {
  _CopyWithStubImpl$Input$ScheduleUpsertInput(this._res);

  TRes _res;

  call({List<Input$ScheduleDayWithTimeInput>? schedule}) => _res;

  schedule(_fn) => _res;
}

class Input$SessionWeeklyStatInput {
  factory Input$SessionWeeklyStatInput({required int lastWeeks}) =>
      Input$SessionWeeklyStatInput._({
        r'lastWeeks': lastWeeks,
      });

  Input$SessionWeeklyStatInput._(this._$data);

  factory Input$SessionWeeklyStatInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$lastWeeks = data['lastWeeks'];
    result$data['lastWeeks'] = (l$lastWeeks as int);
    return Input$SessionWeeklyStatInput._(result$data);
  }

  Map<String, dynamic> _$data;

  int get lastWeeks => (_$data['lastWeeks'] as int);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$lastWeeks = lastWeeks;
    result$data['lastWeeks'] = l$lastWeeks;
    return result$data;
  }

  CopyWith$Input$SessionWeeklyStatInput<Input$SessionWeeklyStatInput>
      get copyWith => CopyWith$Input$SessionWeeklyStatInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$SessionWeeklyStatInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$lastWeeks = lastWeeks;
    final lOther$lastWeeks = other.lastWeeks;
    if (l$lastWeeks != lOther$lastWeeks) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$lastWeeks = lastWeeks;
    return Object.hashAll([l$lastWeeks]);
  }
}

abstract class CopyWith$Input$SessionWeeklyStatInput<TRes> {
  factory CopyWith$Input$SessionWeeklyStatInput(
    Input$SessionWeeklyStatInput instance,
    TRes Function(Input$SessionWeeklyStatInput) then,
  ) = _CopyWithImpl$Input$SessionWeeklyStatInput;

  factory CopyWith$Input$SessionWeeklyStatInput.stub(TRes res) =
      _CopyWithStubImpl$Input$SessionWeeklyStatInput;

  TRes call({int? lastWeeks});
}

class _CopyWithImpl$Input$SessionWeeklyStatInput<TRes>
    implements CopyWith$Input$SessionWeeklyStatInput<TRes> {
  _CopyWithImpl$Input$SessionWeeklyStatInput(
    this._instance,
    this._then,
  );

  final Input$SessionWeeklyStatInput _instance;

  final TRes Function(Input$SessionWeeklyStatInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? lastWeeks = _undefined}) =>
      _then(Input$SessionWeeklyStatInput._({
        ..._instance._$data,
        if (lastWeeks != _undefined && lastWeeks != null)
          'lastWeeks': (lastWeeks as int),
      }));
}

class _CopyWithStubImpl$Input$SessionWeeklyStatInput<TRes>
    implements CopyWith$Input$SessionWeeklyStatInput<TRes> {
  _CopyWithStubImpl$Input$SessionWeeklyStatInput(this._res);

  TRes _res;

  call({int? lastWeeks}) => _res;
}

class Input$TreatmentDateRangeInput {
  factory Input$TreatmentDateRangeInput({
    required String from,
    required String to,
  }) =>
      Input$TreatmentDateRangeInput._({
        r'from': from,
        r'to': to,
      });

  Input$TreatmentDateRangeInput._(this._$data);

  factory Input$TreatmentDateRangeInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$from = data['from'];
    result$data['from'] = (l$from as String);
    final l$to = data['to'];
    result$data['to'] = (l$to as String);
    return Input$TreatmentDateRangeInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get from => (_$data['from'] as String);

  String get to => (_$data['to'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$from = from;
    result$data['from'] = l$from;
    final l$to = to;
    result$data['to'] = l$to;
    return result$data;
  }

  CopyWith$Input$TreatmentDateRangeInput<Input$TreatmentDateRangeInput>
      get copyWith => CopyWith$Input$TreatmentDateRangeInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$TreatmentDateRangeInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$from = from;
    final lOther$from = other.from;
    if (l$from != lOther$from) {
      return false;
    }
    final l$to = to;
    final lOther$to = other.to;
    if (l$to != lOther$to) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$from = from;
    final l$to = to;
    return Object.hashAll([
      l$from,
      l$to,
    ]);
  }
}

abstract class CopyWith$Input$TreatmentDateRangeInput<TRes> {
  factory CopyWith$Input$TreatmentDateRangeInput(
    Input$TreatmentDateRangeInput instance,
    TRes Function(Input$TreatmentDateRangeInput) then,
  ) = _CopyWithImpl$Input$TreatmentDateRangeInput;

  factory CopyWith$Input$TreatmentDateRangeInput.stub(TRes res) =
      _CopyWithStubImpl$Input$TreatmentDateRangeInput;

  TRes call({
    String? from,
    String? to,
  });
}

class _CopyWithImpl$Input$TreatmentDateRangeInput<TRes>
    implements CopyWith$Input$TreatmentDateRangeInput<TRes> {
  _CopyWithImpl$Input$TreatmentDateRangeInput(
    this._instance,
    this._then,
  );

  final Input$TreatmentDateRangeInput _instance;

  final TRes Function(Input$TreatmentDateRangeInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? from = _undefined,
    Object? to = _undefined,
  }) =>
      _then(Input$TreatmentDateRangeInput._({
        ..._instance._$data,
        if (from != _undefined && from != null) 'from': (from as String),
        if (to != _undefined && to != null) 'to': (to as String),
      }));
}

class _CopyWithStubImpl$Input$TreatmentDateRangeInput<TRes>
    implements CopyWith$Input$TreatmentDateRangeInput<TRes> {
  _CopyWithStubImpl$Input$TreatmentDateRangeInput(this._res);

  TRes _res;

  call({
    String? from,
    String? to,
  }) =>
      _res;
}

class Input$TreatmentFeedbackInput {
  factory Input$TreatmentFeedbackInput({
    required String questionId,
    required dynamic response,
  }) =>
      Input$TreatmentFeedbackInput._({
        r'questionId': questionId,
        r'response': response,
      });

  Input$TreatmentFeedbackInput._(this._$data);

  factory Input$TreatmentFeedbackInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$questionId = data['questionId'];
    result$data['questionId'] = (l$questionId as String);
    final l$response = data['response'];
    result$data['response'] = (l$response as dynamic);
    return Input$TreatmentFeedbackInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get questionId => (_$data['questionId'] as String);

  dynamic get response => (_$data['response'] as dynamic);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$questionId = questionId;
    result$data['questionId'] = l$questionId;
    final l$response = response;
    result$data['response'] = l$response;
    return result$data;
  }

  CopyWith$Input$TreatmentFeedbackInput<Input$TreatmentFeedbackInput>
      get copyWith => CopyWith$Input$TreatmentFeedbackInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$TreatmentFeedbackInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$questionId = questionId;
    final lOther$questionId = other.questionId;
    if (l$questionId != lOther$questionId) {
      return false;
    }
    final l$response = response;
    final lOther$response = other.response;
    if (l$response != lOther$response) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$questionId = questionId;
    final l$response = response;
    return Object.hashAll([
      l$questionId,
      l$response,
    ]);
  }
}

abstract class CopyWith$Input$TreatmentFeedbackInput<TRes> {
  factory CopyWith$Input$TreatmentFeedbackInput(
    Input$TreatmentFeedbackInput instance,
    TRes Function(Input$TreatmentFeedbackInput) then,
  ) = _CopyWithImpl$Input$TreatmentFeedbackInput;

  factory CopyWith$Input$TreatmentFeedbackInput.stub(TRes res) =
      _CopyWithStubImpl$Input$TreatmentFeedbackInput;

  TRes call({
    String? questionId,
    dynamic? response,
  });
}

class _CopyWithImpl$Input$TreatmentFeedbackInput<TRes>
    implements CopyWith$Input$TreatmentFeedbackInput<TRes> {
  _CopyWithImpl$Input$TreatmentFeedbackInput(
    this._instance,
    this._then,
  );

  final Input$TreatmentFeedbackInput _instance;

  final TRes Function(Input$TreatmentFeedbackInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? questionId = _undefined,
    Object? response = _undefined,
  }) =>
      _then(Input$TreatmentFeedbackInput._({
        ..._instance._$data,
        if (questionId != _undefined && questionId != null)
          'questionId': (questionId as String),
        if (response != _undefined && response != null)
          'response': (response as dynamic),
      }));
}

class _CopyWithStubImpl$Input$TreatmentFeedbackInput<TRes>
    implements CopyWith$Input$TreatmentFeedbackInput<TRes> {
  _CopyWithStubImpl$Input$TreatmentFeedbackInput(this._res);

  TRes _res;

  call({
    String? questionId,
    dynamic? response,
  }) =>
      _res;
}

class Input$TreatmentSessionInput {
  factory Input$TreatmentSessionInput({
    required String finishedAt,
    String? id,
    required String startedAt,
  }) =>
      Input$TreatmentSessionInput._({
        r'finishedAt': finishedAt,
        if (id != null) r'id': id,
        r'startedAt': startedAt,
      });

  Input$TreatmentSessionInput._(this._$data);

  factory Input$TreatmentSessionInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$finishedAt = data['finishedAt'];
    result$data['finishedAt'] = (l$finishedAt as String);
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    final l$startedAt = data['startedAt'];
    result$data['startedAt'] = (l$startedAt as String);
    return Input$TreatmentSessionInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get finishedAt => (_$data['finishedAt'] as String);

  String? get id => (_$data['id'] as String?);

  String get startedAt => (_$data['startedAt'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$finishedAt = finishedAt;
    result$data['finishedAt'] = l$finishedAt;
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    final l$startedAt = startedAt;
    result$data['startedAt'] = l$startedAt;
    return result$data;
  }

  CopyWith$Input$TreatmentSessionInput<Input$TreatmentSessionInput>
      get copyWith => CopyWith$Input$TreatmentSessionInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$TreatmentSessionInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$finishedAt = finishedAt;
    final lOther$finishedAt = other.finishedAt;
    if (l$finishedAt != lOther$finishedAt) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (_$data.containsKey('id') != other._$data.containsKey('id')) {
      return false;
    }
    if (l$id != lOther$id) {
      return false;
    }
    final l$startedAt = startedAt;
    final lOther$startedAt = other.startedAt;
    if (l$startedAt != lOther$startedAt) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$finishedAt = finishedAt;
    final l$id = id;
    final l$startedAt = startedAt;
    return Object.hashAll([
      l$finishedAt,
      _$data.containsKey('id') ? l$id : const {},
      l$startedAt,
    ]);
  }
}

abstract class CopyWith$Input$TreatmentSessionInput<TRes> {
  factory CopyWith$Input$TreatmentSessionInput(
    Input$TreatmentSessionInput instance,
    TRes Function(Input$TreatmentSessionInput) then,
  ) = _CopyWithImpl$Input$TreatmentSessionInput;

  factory CopyWith$Input$TreatmentSessionInput.stub(TRes res) =
      _CopyWithStubImpl$Input$TreatmentSessionInput;

  TRes call({
    String? finishedAt,
    String? id,
    String? startedAt,
  });
}

class _CopyWithImpl$Input$TreatmentSessionInput<TRes>
    implements CopyWith$Input$TreatmentSessionInput<TRes> {
  _CopyWithImpl$Input$TreatmentSessionInput(
    this._instance,
    this._then,
  );

  final Input$TreatmentSessionInput _instance;

  final TRes Function(Input$TreatmentSessionInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? finishedAt = _undefined,
    Object? id = _undefined,
    Object? startedAt = _undefined,
  }) =>
      _then(Input$TreatmentSessionInput._({
        ..._instance._$data,
        if (finishedAt != _undefined && finishedAt != null)
          'finishedAt': (finishedAt as String),
        if (id != _undefined) 'id': (id as String?),
        if (startedAt != _undefined && startedAt != null)
          'startedAt': (startedAt as String),
      }));
}

class _CopyWithStubImpl$Input$TreatmentSessionInput<TRes>
    implements CopyWith$Input$TreatmentSessionInput<TRes> {
  _CopyWithStubImpl$Input$TreatmentSessionInput(this._res);

  TRes _res;

  call({
    String? finishedAt,
    String? id,
    String? startedAt,
  }) =>
      _res;
}

class Input$TreatmentUpsertInput {
  factory Input$TreatmentUpsertInput({
    required String date,
    List<Input$TreatmentFeedbackInput>? feedback,
    Input$TreatmentSessionInput? session,
  }) =>
      Input$TreatmentUpsertInput._({
        r'date': date,
        if (feedback != null) r'feedback': feedback,
        if (session != null) r'session': session,
      });

  Input$TreatmentUpsertInput._(this._$data);

  factory Input$TreatmentUpsertInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$date = data['date'];
    result$data['date'] = (l$date as String);
    if (data.containsKey('feedback')) {
      final l$feedback = data['feedback'];
      result$data['feedback'] = (l$feedback as List<dynamic>?)
          ?.map((e) => Input$TreatmentFeedbackInput.fromJson(
              (e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('session')) {
      final l$session = data['session'];
      result$data['session'] = l$session == null
          ? null
          : Input$TreatmentSessionInput.fromJson(
              (l$session as Map<String, dynamic>));
    }
    return Input$TreatmentUpsertInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get date => (_$data['date'] as String);

  List<Input$TreatmentFeedbackInput>? get feedback =>
      (_$data['feedback'] as List<Input$TreatmentFeedbackInput>?);

  Input$TreatmentSessionInput? get session =>
      (_$data['session'] as Input$TreatmentSessionInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$date = date;
    result$data['date'] = l$date;
    if (_$data.containsKey('feedback')) {
      final l$feedback = feedback;
      result$data['feedback'] = l$feedback?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('session')) {
      final l$session = session;
      result$data['session'] = l$session?.toJson();
    }
    return result$data;
  }

  CopyWith$Input$TreatmentUpsertInput<Input$TreatmentUpsertInput>
      get copyWith => CopyWith$Input$TreatmentUpsertInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$TreatmentUpsertInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$date = date;
    final lOther$date = other.date;
    if (l$date != lOther$date) {
      return false;
    }
    final l$feedback = feedback;
    final lOther$feedback = other.feedback;
    if (_$data.containsKey('feedback') !=
        other._$data.containsKey('feedback')) {
      return false;
    }
    if (l$feedback != null && lOther$feedback != null) {
      if (l$feedback.length != lOther$feedback.length) {
        return false;
      }
      for (int i = 0; i < l$feedback.length; i++) {
        final l$feedback$entry = l$feedback[i];
        final lOther$feedback$entry = lOther$feedback[i];
        if (l$feedback$entry != lOther$feedback$entry) {
          return false;
        }
      }
    } else if (l$feedback != lOther$feedback) {
      return false;
    }
    final l$session = session;
    final lOther$session = other.session;
    if (_$data.containsKey('session') != other._$data.containsKey('session')) {
      return false;
    }
    if (l$session != lOther$session) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$date = date;
    final l$feedback = feedback;
    final l$session = session;
    return Object.hashAll([
      l$date,
      _$data.containsKey('feedback')
          ? l$feedback == null
              ? null
              : Object.hashAll(l$feedback.map((v) => v))
          : const {},
      _$data.containsKey('session') ? l$session : const {},
    ]);
  }
}

abstract class CopyWith$Input$TreatmentUpsertInput<TRes> {
  factory CopyWith$Input$TreatmentUpsertInput(
    Input$TreatmentUpsertInput instance,
    TRes Function(Input$TreatmentUpsertInput) then,
  ) = _CopyWithImpl$Input$TreatmentUpsertInput;

  factory CopyWith$Input$TreatmentUpsertInput.stub(TRes res) =
      _CopyWithStubImpl$Input$TreatmentUpsertInput;

  TRes call({
    String? date,
    List<Input$TreatmentFeedbackInput>? feedback,
    Input$TreatmentSessionInput? session,
  });
  TRes feedback(
      Iterable<Input$TreatmentFeedbackInput>? Function(
              Iterable<
                  CopyWith$Input$TreatmentFeedbackInput<
                      Input$TreatmentFeedbackInput>>?)
          _fn);
  CopyWith$Input$TreatmentSessionInput<TRes> get session;
}

class _CopyWithImpl$Input$TreatmentUpsertInput<TRes>
    implements CopyWith$Input$TreatmentUpsertInput<TRes> {
  _CopyWithImpl$Input$TreatmentUpsertInput(
    this._instance,
    this._then,
  );

  final Input$TreatmentUpsertInput _instance;

  final TRes Function(Input$TreatmentUpsertInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? date = _undefined,
    Object? feedback = _undefined,
    Object? session = _undefined,
  }) =>
      _then(Input$TreatmentUpsertInput._({
        ..._instance._$data,
        if (date != _undefined && date != null) 'date': (date as String),
        if (feedback != _undefined)
          'feedback': (feedback as List<Input$TreatmentFeedbackInput>?),
        if (session != _undefined)
          'session': (session as Input$TreatmentSessionInput?),
      }));

  TRes feedback(
          Iterable<Input$TreatmentFeedbackInput>? Function(
                  Iterable<
                      CopyWith$Input$TreatmentFeedbackInput<
                          Input$TreatmentFeedbackInput>>?)
              _fn) =>
      call(
          feedback: _fn(_instance.feedback
              ?.map((e) => CopyWith$Input$TreatmentFeedbackInput(
                    e,
                    (i) => i,
                  )))?.toList());

  CopyWith$Input$TreatmentSessionInput<TRes> get session {
    final local$session = _instance.session;
    return local$session == null
        ? CopyWith$Input$TreatmentSessionInput.stub(_then(_instance))
        : CopyWith$Input$TreatmentSessionInput(
            local$session, (e) => call(session: e));
  }
}

class _CopyWithStubImpl$Input$TreatmentUpsertInput<TRes>
    implements CopyWith$Input$TreatmentUpsertInput<TRes> {
  _CopyWithStubImpl$Input$TreatmentUpsertInput(this._res);

  TRes _res;

  call({
    String? date,
    List<Input$TreatmentFeedbackInput>? feedback,
    Input$TreatmentSessionInput? session,
  }) =>
      _res;

  feedback(_fn) => _res;

  CopyWith$Input$TreatmentSessionInput<TRes> get session =>
      CopyWith$Input$TreatmentSessionInput.stub(_res);
}

enum Enum$LanguageCode { EN, FI, SV, $unknown }

String toJson$Enum$LanguageCode(Enum$LanguageCode e) {
  switch (e) {
    case Enum$LanguageCode.EN:
      return r'EN';
    case Enum$LanguageCode.FI:
      return r'FI';
    case Enum$LanguageCode.SV:
      return r'SV';
    case Enum$LanguageCode.$unknown:
      return r'$unknown';
  }
}

Enum$LanguageCode fromJson$Enum$LanguageCode(String value) {
  switch (value) {
    case r'EN':
      return Enum$LanguageCode.EN;
    case r'FI':
      return Enum$LanguageCode.FI;
    case r'SV':
      return Enum$LanguageCode.SV;
    default:
      return Enum$LanguageCode.$unknown;
  }
}

enum Enum$TreatmentFeedbackQuestionExpectedType { BOOLEAN, INTEGER, $unknown }

String toJson$Enum$TreatmentFeedbackQuestionExpectedType(
    Enum$TreatmentFeedbackQuestionExpectedType e) {
  switch (e) {
    case Enum$TreatmentFeedbackQuestionExpectedType.BOOLEAN:
      return r'BOOLEAN';
    case Enum$TreatmentFeedbackQuestionExpectedType.INTEGER:
      return r'INTEGER';
    case Enum$TreatmentFeedbackQuestionExpectedType.$unknown:
      return r'$unknown';
  }
}

Enum$TreatmentFeedbackQuestionExpectedType
    fromJson$Enum$TreatmentFeedbackQuestionExpectedType(String value) {
  switch (value) {
    case r'BOOLEAN':
      return Enum$TreatmentFeedbackQuestionExpectedType.BOOLEAN;
    case r'INTEGER':
      return Enum$TreatmentFeedbackQuestionExpectedType.INTEGER;
    default:
      return Enum$TreatmentFeedbackQuestionExpectedType.$unknown;
  }
}

enum Enum$TreatmentState { DONE, FUTURE_TREATMENT, MISSED, $unknown }

String toJson$Enum$TreatmentState(Enum$TreatmentState e) {
  switch (e) {
    case Enum$TreatmentState.DONE:
      return r'DONE';
    case Enum$TreatmentState.FUTURE_TREATMENT:
      return r'FUTURE_TREATMENT';
    case Enum$TreatmentState.MISSED:
      return r'MISSED';
    case Enum$TreatmentState.$unknown:
      return r'$unknown';
  }
}

Enum$TreatmentState fromJson$Enum$TreatmentState(String value) {
  switch (value) {
    case r'DONE':
      return Enum$TreatmentState.DONE;
    case r'FUTURE_TREATMENT':
      return Enum$TreatmentState.FUTURE_TREATMENT;
    case r'MISSED':
      return Enum$TreatmentState.MISSED;
    default:
      return Enum$TreatmentState.$unknown;
  }
}

enum Enum$__TypeKind {
  SCALAR,
  OBJECT,
  INTERFACE,
  UNION,
  ENUM,
  INPUT_OBJECT,
  LIST,
  NON_NULL,
  $unknown
}

String toJson$Enum$__TypeKind(Enum$__TypeKind e) {
  switch (e) {
    case Enum$__TypeKind.SCALAR:
      return r'SCALAR';
    case Enum$__TypeKind.OBJECT:
      return r'OBJECT';
    case Enum$__TypeKind.INTERFACE:
      return r'INTERFACE';
    case Enum$__TypeKind.UNION:
      return r'UNION';
    case Enum$__TypeKind.ENUM:
      return r'ENUM';
    case Enum$__TypeKind.INPUT_OBJECT:
      return r'INPUT_OBJECT';
    case Enum$__TypeKind.LIST:
      return r'LIST';
    case Enum$__TypeKind.NON_NULL:
      return r'NON_NULL';
    case Enum$__TypeKind.$unknown:
      return r'$unknown';
  }
}

Enum$__TypeKind fromJson$Enum$__TypeKind(String value) {
  switch (value) {
    case r'SCALAR':
      return Enum$__TypeKind.SCALAR;
    case r'OBJECT':
      return Enum$__TypeKind.OBJECT;
    case r'INTERFACE':
      return Enum$__TypeKind.INTERFACE;
    case r'UNION':
      return Enum$__TypeKind.UNION;
    case r'ENUM':
      return Enum$__TypeKind.ENUM;
    case r'INPUT_OBJECT':
      return Enum$__TypeKind.INPUT_OBJECT;
    case r'LIST':
      return Enum$__TypeKind.LIST;
    case r'NON_NULL':
      return Enum$__TypeKind.NON_NULL;
    default:
      return Enum$__TypeKind.$unknown;
  }
}

enum Enum$__DirectiveLocation {
  QUERY,
  MUTATION,
  SUBSCRIPTION,
  FIELD,
  FRAGMENT_DEFINITION,
  FRAGMENT_SPREAD,
  INLINE_FRAGMENT,
  VARIABLE_DEFINITION,
  SCHEMA,
  SCALAR,
  OBJECT,
  FIELD_DEFINITION,
  ARGUMENT_DEFINITION,
  INTERFACE,
  UNION,
  ENUM,
  ENUM_VALUE,
  INPUT_OBJECT,
  INPUT_FIELD_DEFINITION,
  $unknown
}

String toJson$Enum$__DirectiveLocation(Enum$__DirectiveLocation e) {
  switch (e) {
    case Enum$__DirectiveLocation.QUERY:
      return r'QUERY';
    case Enum$__DirectiveLocation.MUTATION:
      return r'MUTATION';
    case Enum$__DirectiveLocation.SUBSCRIPTION:
      return r'SUBSCRIPTION';
    case Enum$__DirectiveLocation.FIELD:
      return r'FIELD';
    case Enum$__DirectiveLocation.FRAGMENT_DEFINITION:
      return r'FRAGMENT_DEFINITION';
    case Enum$__DirectiveLocation.FRAGMENT_SPREAD:
      return r'FRAGMENT_SPREAD';
    case Enum$__DirectiveLocation.INLINE_FRAGMENT:
      return r'INLINE_FRAGMENT';
    case Enum$__DirectiveLocation.VARIABLE_DEFINITION:
      return r'VARIABLE_DEFINITION';
    case Enum$__DirectiveLocation.SCHEMA:
      return r'SCHEMA';
    case Enum$__DirectiveLocation.SCALAR:
      return r'SCALAR';
    case Enum$__DirectiveLocation.OBJECT:
      return r'OBJECT';
    case Enum$__DirectiveLocation.FIELD_DEFINITION:
      return r'FIELD_DEFINITION';
    case Enum$__DirectiveLocation.ARGUMENT_DEFINITION:
      return r'ARGUMENT_DEFINITION';
    case Enum$__DirectiveLocation.INTERFACE:
      return r'INTERFACE';
    case Enum$__DirectiveLocation.UNION:
      return r'UNION';
    case Enum$__DirectiveLocation.ENUM:
      return r'ENUM';
    case Enum$__DirectiveLocation.ENUM_VALUE:
      return r'ENUM_VALUE';
    case Enum$__DirectiveLocation.INPUT_OBJECT:
      return r'INPUT_OBJECT';
    case Enum$__DirectiveLocation.INPUT_FIELD_DEFINITION:
      return r'INPUT_FIELD_DEFINITION';
    case Enum$__DirectiveLocation.$unknown:
      return r'$unknown';
  }
}

Enum$__DirectiveLocation fromJson$Enum$__DirectiveLocation(String value) {
  switch (value) {
    case r'QUERY':
      return Enum$__DirectiveLocation.QUERY;
    case r'MUTATION':
      return Enum$__DirectiveLocation.MUTATION;
    case r'SUBSCRIPTION':
      return Enum$__DirectiveLocation.SUBSCRIPTION;
    case r'FIELD':
      return Enum$__DirectiveLocation.FIELD;
    case r'FRAGMENT_DEFINITION':
      return Enum$__DirectiveLocation.FRAGMENT_DEFINITION;
    case r'FRAGMENT_SPREAD':
      return Enum$__DirectiveLocation.FRAGMENT_SPREAD;
    case r'INLINE_FRAGMENT':
      return Enum$__DirectiveLocation.INLINE_FRAGMENT;
    case r'VARIABLE_DEFINITION':
      return Enum$__DirectiveLocation.VARIABLE_DEFINITION;
    case r'SCHEMA':
      return Enum$__DirectiveLocation.SCHEMA;
    case r'SCALAR':
      return Enum$__DirectiveLocation.SCALAR;
    case r'OBJECT':
      return Enum$__DirectiveLocation.OBJECT;
    case r'FIELD_DEFINITION':
      return Enum$__DirectiveLocation.FIELD_DEFINITION;
    case r'ARGUMENT_DEFINITION':
      return Enum$__DirectiveLocation.ARGUMENT_DEFINITION;
    case r'INTERFACE':
      return Enum$__DirectiveLocation.INTERFACE;
    case r'UNION':
      return Enum$__DirectiveLocation.UNION;
    case r'ENUM':
      return Enum$__DirectiveLocation.ENUM;
    case r'ENUM_VALUE':
      return Enum$__DirectiveLocation.ENUM_VALUE;
    case r'INPUT_OBJECT':
      return Enum$__DirectiveLocation.INPUT_OBJECT;
    case r'INPUT_FIELD_DEFINITION':
      return Enum$__DirectiveLocation.INPUT_FIELD_DEFINITION;
    default:
      return Enum$__DirectiveLocation.$unknown;
  }
}

const possibleTypesMap = <String, Set<String>>{};
