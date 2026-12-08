class Input$ApplePayWalletContentInput {
  factory Input$ApplePayWalletContentInput({
    required Input$MailingAddressInput billingAddress,
    required String data,
    required Input$ApplePayWalletHeaderInput header,
    String? lastDigits,
    required String signature,
    required String version,
  }) =>
      Input$ApplePayWalletContentInput._({
        r'billingAddress': billingAddress,
        r'data': data,
        r'header': header,
        if (lastDigits != null) r'lastDigits': lastDigits,
        r'signature': signature,
        r'version': version,
      });

  Input$ApplePayWalletContentInput._(this._$data);

  factory Input$ApplePayWalletContentInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$billingAddress = data['billingAddress'];
    result$data['billingAddress'] = Input$MailingAddressInput.fromJson(
        (l$billingAddress as Map<String, dynamic>));
    final l$data = data['data'];
    result$data['data'] = (l$data as String);
    final l$header = data['header'];
    result$data['header'] = Input$ApplePayWalletHeaderInput.fromJson(
        (l$header as Map<String, dynamic>));
    if (data.containsKey('lastDigits')) {
      final l$lastDigits = data['lastDigits'];
      result$data['lastDigits'] = (l$lastDigits as String?);
    }
    final l$signature = data['signature'];
    result$data['signature'] = (l$signature as String);
    final l$version = data['version'];
    result$data['version'] = (l$version as String);
    return Input$ApplePayWalletContentInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MailingAddressInput get billingAddress =>
      (_$data['billingAddress'] as Input$MailingAddressInput);

  String get data => (_$data['data'] as String);

  Input$ApplePayWalletHeaderInput get header =>
      (_$data['header'] as Input$ApplePayWalletHeaderInput);

  String? get lastDigits => (_$data['lastDigits'] as String?);

  String get signature => (_$data['signature'] as String);

  String get version => (_$data['version'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$billingAddress = billingAddress;
    result$data['billingAddress'] = l$billingAddress.toJson();
    final l$data = data;
    result$data['data'] = l$data;
    final l$header = header;
    result$data['header'] = l$header.toJson();
    if (_$data.containsKey('lastDigits')) {
      final l$lastDigits = lastDigits;
      result$data['lastDigits'] = l$lastDigits;
    }
    final l$signature = signature;
    result$data['signature'] = l$signature;
    final l$version = version;
    result$data['version'] = l$version;
    return result$data;
  }

  CopyWith$Input$ApplePayWalletContentInput<Input$ApplePayWalletContentInput>
      get copyWith => CopyWith$Input$ApplePayWalletContentInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ApplePayWalletContentInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddress = billingAddress;
    final lOther$billingAddress = other.billingAddress;
    if (l$billingAddress != lOther$billingAddress) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (l$data != lOther$data) {
      return false;
    }
    final l$header = header;
    final lOther$header = other.header;
    if (l$header != lOther$header) {
      return false;
    }
    final l$lastDigits = lastDigits;
    final lOther$lastDigits = other.lastDigits;
    if (_$data.containsKey('lastDigits') !=
        other._$data.containsKey('lastDigits')) {
      return false;
    }
    if (l$lastDigits != lOther$lastDigits) {
      return false;
    }
    final l$signature = signature;
    final lOther$signature = other.signature;
    if (l$signature != lOther$signature) {
      return false;
    }
    final l$version = version;
    final lOther$version = other.version;
    if (l$version != lOther$version) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$billingAddress = billingAddress;
    final l$data = data;
    final l$header = header;
    final l$lastDigits = lastDigits;
    final l$signature = signature;
    final l$version = version;
    return Object.hashAll([
      l$billingAddress,
      l$data,
      l$header,
      _$data.containsKey('lastDigits') ? l$lastDigits : const {},
      l$signature,
      l$version,
    ]);
  }
}

abstract class CopyWith$Input$ApplePayWalletContentInput<TRes> {
  factory CopyWith$Input$ApplePayWalletContentInput(
    Input$ApplePayWalletContentInput instance,
    TRes Function(Input$ApplePayWalletContentInput) then,
  ) = _CopyWithImpl$Input$ApplePayWalletContentInput;

  factory CopyWith$Input$ApplePayWalletContentInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ApplePayWalletContentInput;

  TRes call({
    Input$MailingAddressInput? billingAddress,
    String? data,
    Input$ApplePayWalletHeaderInput? header,
    String? lastDigits,
    String? signature,
    String? version,
  });
  CopyWith$Input$MailingAddressInput<TRes> get billingAddress;
  CopyWith$Input$ApplePayWalletHeaderInput<TRes> get header;
}

class _CopyWithImpl$Input$ApplePayWalletContentInput<TRes>
    implements CopyWith$Input$ApplePayWalletContentInput<TRes> {
  _CopyWithImpl$Input$ApplePayWalletContentInput(
    this._instance,
    this._then,
  );

  final Input$ApplePayWalletContentInput _instance;

  final TRes Function(Input$ApplePayWalletContentInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingAddress = _undefined,
    Object? data = _undefined,
    Object? header = _undefined,
    Object? lastDigits = _undefined,
    Object? signature = _undefined,
    Object? version = _undefined,
  }) =>
      _then(Input$ApplePayWalletContentInput._({
        ..._instance._$data,
        if (billingAddress != _undefined && billingAddress != null)
          'billingAddress': (billingAddress as Input$MailingAddressInput),
        if (data != _undefined && data != null) 'data': (data as String),
        if (header != _undefined && header != null)
          'header': (header as Input$ApplePayWalletHeaderInput),
        if (lastDigits != _undefined) 'lastDigits': (lastDigits as String?),
        if (signature != _undefined && signature != null)
          'signature': (signature as String),
        if (version != _undefined && version != null)
          'version': (version as String),
      }));

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress {
    final local$billingAddress = _instance.billingAddress;
    return CopyWith$Input$MailingAddressInput(
        local$billingAddress, (e) => call(billingAddress: e));
  }

  CopyWith$Input$ApplePayWalletHeaderInput<TRes> get header {
    final local$header = _instance.header;
    return CopyWith$Input$ApplePayWalletHeaderInput(
        local$header, (e) => call(header: e));
  }
}

class _CopyWithStubImpl$Input$ApplePayWalletContentInput<TRes>
    implements CopyWith$Input$ApplePayWalletContentInput<TRes> {
  _CopyWithStubImpl$Input$ApplePayWalletContentInput(this._res);

  TRes _res;

  call({
    Input$MailingAddressInput? billingAddress,
    String? data,
    Input$ApplePayWalletHeaderInput? header,
    String? lastDigits,
    String? signature,
    String? version,
  }) =>
      _res;

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);

  CopyWith$Input$ApplePayWalletHeaderInput<TRes> get header =>
      CopyWith$Input$ApplePayWalletHeaderInput.stub(_res);
}

class Input$ApplePayWalletHeaderInput {
  factory Input$ApplePayWalletHeaderInput({
    String? applicationData,
    required String ephemeralPublicKey,
    required String publicKeyHash,
    required String transactionId,
  }) =>
      Input$ApplePayWalletHeaderInput._({
        if (applicationData != null) r'applicationData': applicationData,
        r'ephemeralPublicKey': ephemeralPublicKey,
        r'publicKeyHash': publicKeyHash,
        r'transactionId': transactionId,
      });

  Input$ApplePayWalletHeaderInput._(this._$data);

  factory Input$ApplePayWalletHeaderInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('applicationData')) {
      final l$applicationData = data['applicationData'];
      result$data['applicationData'] = (l$applicationData as String?);
    }
    final l$ephemeralPublicKey = data['ephemeralPublicKey'];
    result$data['ephemeralPublicKey'] = (l$ephemeralPublicKey as String);
    final l$publicKeyHash = data['publicKeyHash'];
    result$data['publicKeyHash'] = (l$publicKeyHash as String);
    final l$transactionId = data['transactionId'];
    result$data['transactionId'] = (l$transactionId as String);
    return Input$ApplePayWalletHeaderInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get applicationData => (_$data['applicationData'] as String?);

  String get ephemeralPublicKey => (_$data['ephemeralPublicKey'] as String);

  String get publicKeyHash => (_$data['publicKeyHash'] as String);

  String get transactionId => (_$data['transactionId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('applicationData')) {
      final l$applicationData = applicationData;
      result$data['applicationData'] = l$applicationData;
    }
    final l$ephemeralPublicKey = ephemeralPublicKey;
    result$data['ephemeralPublicKey'] = l$ephemeralPublicKey;
    final l$publicKeyHash = publicKeyHash;
    result$data['publicKeyHash'] = l$publicKeyHash;
    final l$transactionId = transactionId;
    result$data['transactionId'] = l$transactionId;
    return result$data;
  }

  CopyWith$Input$ApplePayWalletHeaderInput<Input$ApplePayWalletHeaderInput>
      get copyWith => CopyWith$Input$ApplePayWalletHeaderInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ApplePayWalletHeaderInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$applicationData = applicationData;
    final lOther$applicationData = other.applicationData;
    if (_$data.containsKey('applicationData') !=
        other._$data.containsKey('applicationData')) {
      return false;
    }
    if (l$applicationData != lOther$applicationData) {
      return false;
    }
    final l$ephemeralPublicKey = ephemeralPublicKey;
    final lOther$ephemeralPublicKey = other.ephemeralPublicKey;
    if (l$ephemeralPublicKey != lOther$ephemeralPublicKey) {
      return false;
    }
    final l$publicKeyHash = publicKeyHash;
    final lOther$publicKeyHash = other.publicKeyHash;
    if (l$publicKeyHash != lOther$publicKeyHash) {
      return false;
    }
    final l$transactionId = transactionId;
    final lOther$transactionId = other.transactionId;
    if (l$transactionId != lOther$transactionId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$applicationData = applicationData;
    final l$ephemeralPublicKey = ephemeralPublicKey;
    final l$publicKeyHash = publicKeyHash;
    final l$transactionId = transactionId;
    return Object.hashAll([
      _$data.containsKey('applicationData') ? l$applicationData : const {},
      l$ephemeralPublicKey,
      l$publicKeyHash,
      l$transactionId,
    ]);
  }
}

abstract class CopyWith$Input$ApplePayWalletHeaderInput<TRes> {
  factory CopyWith$Input$ApplePayWalletHeaderInput(
    Input$ApplePayWalletHeaderInput instance,
    TRes Function(Input$ApplePayWalletHeaderInput) then,
  ) = _CopyWithImpl$Input$ApplePayWalletHeaderInput;

  factory CopyWith$Input$ApplePayWalletHeaderInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ApplePayWalletHeaderInput;

  TRes call({
    String? applicationData,
    String? ephemeralPublicKey,
    String? publicKeyHash,
    String? transactionId,
  });
}

class _CopyWithImpl$Input$ApplePayWalletHeaderInput<TRes>
    implements CopyWith$Input$ApplePayWalletHeaderInput<TRes> {
  _CopyWithImpl$Input$ApplePayWalletHeaderInput(
    this._instance,
    this._then,
  );

  final Input$ApplePayWalletHeaderInput _instance;

  final TRes Function(Input$ApplePayWalletHeaderInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? applicationData = _undefined,
    Object? ephemeralPublicKey = _undefined,
    Object? publicKeyHash = _undefined,
    Object? transactionId = _undefined,
  }) =>
      _then(Input$ApplePayWalletHeaderInput._({
        ..._instance._$data,
        if (applicationData != _undefined)
          'applicationData': (applicationData as String?),
        if (ephemeralPublicKey != _undefined && ephemeralPublicKey != null)
          'ephemeralPublicKey': (ephemeralPublicKey as String),
        if (publicKeyHash != _undefined && publicKeyHash != null)
          'publicKeyHash': (publicKeyHash as String),
        if (transactionId != _undefined && transactionId != null)
          'transactionId': (transactionId as String),
      }));
}

class _CopyWithStubImpl$Input$ApplePayWalletHeaderInput<TRes>
    implements CopyWith$Input$ApplePayWalletHeaderInput<TRes> {
  _CopyWithStubImpl$Input$ApplePayWalletHeaderInput(this._res);

  TRes _res;

  call({
    String? applicationData,
    String? ephemeralPublicKey,
    String? publicKeyHash,
    String? transactionId,
  }) =>
      _res;
}

class Input$AttributeInput {
  factory Input$AttributeInput({
    required String key,
    required String value,
  }) =>
      Input$AttributeInput._({
        r'key': key,
        r'value': value,
      });

  Input$AttributeInput._(this._$data);

  factory Input$AttributeInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$key = data['key'];
    result$data['key'] = (l$key as String);
    final l$value = data['value'];
    result$data['value'] = (l$value as String);
    return Input$AttributeInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get key => (_$data['key'] as String);

  String get value => (_$data['value'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$key = key;
    result$data['key'] = l$key;
    final l$value = value;
    result$data['value'] = l$value;
    return result$data;
  }

  CopyWith$Input$AttributeInput<Input$AttributeInput> get copyWith =>
      CopyWith$Input$AttributeInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$AttributeInput) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    return Object.hashAll([
      l$key,
      l$value,
    ]);
  }
}

abstract class CopyWith$Input$AttributeInput<TRes> {
  factory CopyWith$Input$AttributeInput(
    Input$AttributeInput instance,
    TRes Function(Input$AttributeInput) then,
  ) = _CopyWithImpl$Input$AttributeInput;

  factory CopyWith$Input$AttributeInput.stub(TRes res) =
      _CopyWithStubImpl$Input$AttributeInput;

  TRes call({
    String? key,
    String? value,
  });
}

class _CopyWithImpl$Input$AttributeInput<TRes>
    implements CopyWith$Input$AttributeInput<TRes> {
  _CopyWithImpl$Input$AttributeInput(
    this._instance,
    this._then,
  );

  final Input$AttributeInput _instance;

  final TRes Function(Input$AttributeInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
  }) =>
      _then(Input$AttributeInput._({
        ..._instance._$data,
        if (key != _undefined && key != null) 'key': (key as String),
        if (value != _undefined && value != null) 'value': (value as String),
      }));
}

class _CopyWithStubImpl$Input$AttributeInput<TRes>
    implements CopyWith$Input$AttributeInput<TRes> {
  _CopyWithStubImpl$Input$AttributeInput(this._res);

  TRes _res;

  call({
    String? key,
    String? value,
  }) =>
      _res;
}

class Input$CartBuyerIdentityInput {
  factory Input$CartBuyerIdentityInput({
    String? email,
    String? phone,
    Enum$CountryCode? countryCode,
    String? customerAccessToken,
    List<Input$DeliveryAddressInput>? deliveryAddressPreferences,
    List<String>? walletPreferences,
  }) =>
      Input$CartBuyerIdentityInput._({
        if (email != null) r'email': email,
        if (phone != null) r'phone': phone,
        if (countryCode != null) r'countryCode': countryCode,
        if (customerAccessToken != null)
          r'customerAccessToken': customerAccessToken,
        if (deliveryAddressPreferences != null)
          r'deliveryAddressPreferences': deliveryAddressPreferences,
        if (walletPreferences != null) r'walletPreferences': walletPreferences,
      });

  Input$CartBuyerIdentityInput._(this._$data);

  factory Input$CartBuyerIdentityInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('phone')) {
      final l$phone = data['phone'];
      result$data['phone'] = (l$phone as String?);
    }
    if (data.containsKey('countryCode')) {
      final l$countryCode = data['countryCode'];
      result$data['countryCode'] = l$countryCode == null
          ? null
          : fromJson$Enum$CountryCode((l$countryCode as String));
    }
    if (data.containsKey('customerAccessToken')) {
      final l$customerAccessToken = data['customerAccessToken'];
      result$data['customerAccessToken'] = (l$customerAccessToken as String?);
    }
    if (data.containsKey('deliveryAddressPreferences')) {
      final l$deliveryAddressPreferences = data['deliveryAddressPreferences'];
      result$data['deliveryAddressPreferences'] = (l$deliveryAddressPreferences
              as List<dynamic>?)
          ?.map((e) =>
              Input$DeliveryAddressInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('walletPreferences')) {
      final l$walletPreferences = data['walletPreferences'];
      result$data['walletPreferences'] = (l$walletPreferences as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList();
    }
    return Input$CartBuyerIdentityInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get email => (_$data['email'] as String?);

  String? get phone => (_$data['phone'] as String?);

  Enum$CountryCode? get countryCode =>
      (_$data['countryCode'] as Enum$CountryCode?);

  String? get customerAccessToken => (_$data['customerAccessToken'] as String?);

  List<Input$DeliveryAddressInput>? get deliveryAddressPreferences =>
      (_$data['deliveryAddressPreferences']
          as List<Input$DeliveryAddressInput>?);

  List<String>? get walletPreferences =>
      (_$data['walletPreferences'] as List<String>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('phone')) {
      final l$phone = phone;
      result$data['phone'] = l$phone;
    }
    if (_$data.containsKey('countryCode')) {
      final l$countryCode = countryCode;
      result$data['countryCode'] =
          l$countryCode == null ? null : toJson$Enum$CountryCode(l$countryCode);
    }
    if (_$data.containsKey('customerAccessToken')) {
      final l$customerAccessToken = customerAccessToken;
      result$data['customerAccessToken'] = l$customerAccessToken;
    }
    if (_$data.containsKey('deliveryAddressPreferences')) {
      final l$deliveryAddressPreferences = deliveryAddressPreferences;
      result$data['deliveryAddressPreferences'] =
          l$deliveryAddressPreferences?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('walletPreferences')) {
      final l$walletPreferences = walletPreferences;
      result$data['walletPreferences'] =
          l$walletPreferences?.map((e) => e).toList();
    }
    return result$data;
  }

  CopyWith$Input$CartBuyerIdentityInput<Input$CartBuyerIdentityInput>
      get copyWith => CopyWith$Input$CartBuyerIdentityInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartBuyerIdentityInput) ||
        runtimeType != other.runtimeType) {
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
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (_$data.containsKey('phone') != other._$data.containsKey('phone')) {
      return false;
    }
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$countryCode = countryCode;
    final lOther$countryCode = other.countryCode;
    if (_$data.containsKey('countryCode') !=
        other._$data.containsKey('countryCode')) {
      return false;
    }
    if (l$countryCode != lOther$countryCode) {
      return false;
    }
    final l$customerAccessToken = customerAccessToken;
    final lOther$customerAccessToken = other.customerAccessToken;
    if (_$data.containsKey('customerAccessToken') !=
        other._$data.containsKey('customerAccessToken')) {
      return false;
    }
    if (l$customerAccessToken != lOther$customerAccessToken) {
      return false;
    }
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    final lOther$deliveryAddressPreferences = other.deliveryAddressPreferences;
    if (_$data.containsKey('deliveryAddressPreferences') !=
        other._$data.containsKey('deliveryAddressPreferences')) {
      return false;
    }
    if (l$deliveryAddressPreferences != null &&
        lOther$deliveryAddressPreferences != null) {
      if (l$deliveryAddressPreferences.length !=
          lOther$deliveryAddressPreferences.length) {
        return false;
      }
      for (int i = 0; i < l$deliveryAddressPreferences.length; i++) {
        final l$deliveryAddressPreferences$entry =
            l$deliveryAddressPreferences[i];
        final lOther$deliveryAddressPreferences$entry =
            lOther$deliveryAddressPreferences[i];
        if (l$deliveryAddressPreferences$entry !=
            lOther$deliveryAddressPreferences$entry) {
          return false;
        }
      }
    } else if (l$deliveryAddressPreferences !=
        lOther$deliveryAddressPreferences) {
      return false;
    }
    final l$walletPreferences = walletPreferences;
    final lOther$walletPreferences = other.walletPreferences;
    if (_$data.containsKey('walletPreferences') !=
        other._$data.containsKey('walletPreferences')) {
      return false;
    }
    if (l$walletPreferences != null && lOther$walletPreferences != null) {
      if (l$walletPreferences.length != lOther$walletPreferences.length) {
        return false;
      }
      for (int i = 0; i < l$walletPreferences.length; i++) {
        final l$walletPreferences$entry = l$walletPreferences[i];
        final lOther$walletPreferences$entry = lOther$walletPreferences[i];
        if (l$walletPreferences$entry != lOther$walletPreferences$entry) {
          return false;
        }
      }
    } else if (l$walletPreferences != lOther$walletPreferences) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$phone = phone;
    final l$countryCode = countryCode;
    final l$customerAccessToken = customerAccessToken;
    final l$deliveryAddressPreferences = deliveryAddressPreferences;
    final l$walletPreferences = walletPreferences;
    return Object.hashAll([
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('phone') ? l$phone : const {},
      _$data.containsKey('countryCode') ? l$countryCode : const {},
      _$data.containsKey('customerAccessToken')
          ? l$customerAccessToken
          : const {},
      _$data.containsKey('deliveryAddressPreferences')
          ? l$deliveryAddressPreferences == null
              ? null
              : Object.hashAll(l$deliveryAddressPreferences.map((v) => v))
          : const {},
      _$data.containsKey('walletPreferences')
          ? l$walletPreferences == null
              ? null
              : Object.hashAll(l$walletPreferences.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartBuyerIdentityInput<TRes> {
  factory CopyWith$Input$CartBuyerIdentityInput(
    Input$CartBuyerIdentityInput instance,
    TRes Function(Input$CartBuyerIdentityInput) then,
  ) = _CopyWithImpl$Input$CartBuyerIdentityInput;

  factory CopyWith$Input$CartBuyerIdentityInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartBuyerIdentityInput;

  TRes call({
    String? email,
    String? phone,
    Enum$CountryCode? countryCode,
    String? customerAccessToken,
    List<Input$DeliveryAddressInput>? deliveryAddressPreferences,
    List<String>? walletPreferences,
  });
  TRes deliveryAddressPreferences(
      Iterable<Input$DeliveryAddressInput>? Function(
              Iterable<
                  CopyWith$Input$DeliveryAddressInput<
                      Input$DeliveryAddressInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CartBuyerIdentityInput<TRes>
    implements CopyWith$Input$CartBuyerIdentityInput<TRes> {
  _CopyWithImpl$Input$CartBuyerIdentityInput(
    this._instance,
    this._then,
  );

  final Input$CartBuyerIdentityInput _instance;

  final TRes Function(Input$CartBuyerIdentityInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? countryCode = _undefined,
    Object? customerAccessToken = _undefined,
    Object? deliveryAddressPreferences = _undefined,
    Object? walletPreferences = _undefined,
  }) =>
      _then(Input$CartBuyerIdentityInput._({
        ..._instance._$data,
        if (email != _undefined) 'email': (email as String?),
        if (phone != _undefined) 'phone': (phone as String?),
        if (countryCode != _undefined)
          'countryCode': (countryCode as Enum$CountryCode?),
        if (customerAccessToken != _undefined)
          'customerAccessToken': (customerAccessToken as String?),
        if (deliveryAddressPreferences != _undefined)
          'deliveryAddressPreferences':
              (deliveryAddressPreferences as List<Input$DeliveryAddressInput>?),
        if (walletPreferences != _undefined)
          'walletPreferences': (walletPreferences as List<String>?),
      }));

  TRes deliveryAddressPreferences(
          Iterable<Input$DeliveryAddressInput>? Function(
                  Iterable<
                      CopyWith$Input$DeliveryAddressInput<
                          Input$DeliveryAddressInput>>?)
              _fn) =>
      call(
          deliveryAddressPreferences: _fn(_instance.deliveryAddressPreferences
              ?.map((e) => CopyWith$Input$DeliveryAddressInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CartBuyerIdentityInput<TRes>
    implements CopyWith$Input$CartBuyerIdentityInput<TRes> {
  _CopyWithStubImpl$Input$CartBuyerIdentityInput(this._res);

  TRes _res;

  call({
    String? email,
    String? phone,
    Enum$CountryCode? countryCode,
    String? customerAccessToken,
    List<Input$DeliveryAddressInput>? deliveryAddressPreferences,
    List<String>? walletPreferences,
  }) =>
      _res;

  deliveryAddressPreferences(_fn) => _res;
}

class Input$CartDirectPaymentMethodInput {
  factory Input$CartDirectPaymentMethodInput({
    required Input$MailingAddressInput billingAddress,
    required String sessionId,
    Enum$CartCardSource? cardSource,
  }) =>
      Input$CartDirectPaymentMethodInput._({
        r'billingAddress': billingAddress,
        r'sessionId': sessionId,
        if (cardSource != null) r'cardSource': cardSource,
      });

  Input$CartDirectPaymentMethodInput._(this._$data);

  factory Input$CartDirectPaymentMethodInput.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$billingAddress = data['billingAddress'];
    result$data['billingAddress'] = Input$MailingAddressInput.fromJson(
        (l$billingAddress as Map<String, dynamic>));
    final l$sessionId = data['sessionId'];
    result$data['sessionId'] = (l$sessionId as String);
    if (data.containsKey('cardSource')) {
      final l$cardSource = data['cardSource'];
      result$data['cardSource'] = l$cardSource == null
          ? null
          : fromJson$Enum$CartCardSource((l$cardSource as String));
    }
    return Input$CartDirectPaymentMethodInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MailingAddressInput get billingAddress =>
      (_$data['billingAddress'] as Input$MailingAddressInput);

  String get sessionId => (_$data['sessionId'] as String);

  Enum$CartCardSource? get cardSource =>
      (_$data['cardSource'] as Enum$CartCardSource?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$billingAddress = billingAddress;
    result$data['billingAddress'] = l$billingAddress.toJson();
    final l$sessionId = sessionId;
    result$data['sessionId'] = l$sessionId;
    if (_$data.containsKey('cardSource')) {
      final l$cardSource = cardSource;
      result$data['cardSource'] = l$cardSource == null
          ? null
          : toJson$Enum$CartCardSource(l$cardSource);
    }
    return result$data;
  }

  CopyWith$Input$CartDirectPaymentMethodInput<
          Input$CartDirectPaymentMethodInput>
      get copyWith => CopyWith$Input$CartDirectPaymentMethodInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartDirectPaymentMethodInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddress = billingAddress;
    final lOther$billingAddress = other.billingAddress;
    if (l$billingAddress != lOther$billingAddress) {
      return false;
    }
    final l$sessionId = sessionId;
    final lOther$sessionId = other.sessionId;
    if (l$sessionId != lOther$sessionId) {
      return false;
    }
    final l$cardSource = cardSource;
    final lOther$cardSource = other.cardSource;
    if (_$data.containsKey('cardSource') !=
        other._$data.containsKey('cardSource')) {
      return false;
    }
    if (l$cardSource != lOther$cardSource) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$billingAddress = billingAddress;
    final l$sessionId = sessionId;
    final l$cardSource = cardSource;
    return Object.hashAll([
      l$billingAddress,
      l$sessionId,
      _$data.containsKey('cardSource') ? l$cardSource : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartDirectPaymentMethodInput<TRes> {
  factory CopyWith$Input$CartDirectPaymentMethodInput(
    Input$CartDirectPaymentMethodInput instance,
    TRes Function(Input$CartDirectPaymentMethodInput) then,
  ) = _CopyWithImpl$Input$CartDirectPaymentMethodInput;

  factory CopyWith$Input$CartDirectPaymentMethodInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartDirectPaymentMethodInput;

  TRes call({
    Input$MailingAddressInput? billingAddress,
    String? sessionId,
    Enum$CartCardSource? cardSource,
  });
  CopyWith$Input$MailingAddressInput<TRes> get billingAddress;
}

class _CopyWithImpl$Input$CartDirectPaymentMethodInput<TRes>
    implements CopyWith$Input$CartDirectPaymentMethodInput<TRes> {
  _CopyWithImpl$Input$CartDirectPaymentMethodInput(
    this._instance,
    this._then,
  );

  final Input$CartDirectPaymentMethodInput _instance;

  final TRes Function(Input$CartDirectPaymentMethodInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingAddress = _undefined,
    Object? sessionId = _undefined,
    Object? cardSource = _undefined,
  }) =>
      _then(Input$CartDirectPaymentMethodInput._({
        ..._instance._$data,
        if (billingAddress != _undefined && billingAddress != null)
          'billingAddress': (billingAddress as Input$MailingAddressInput),
        if (sessionId != _undefined && sessionId != null)
          'sessionId': (sessionId as String),
        if (cardSource != _undefined)
          'cardSource': (cardSource as Enum$CartCardSource?),
      }));

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress {
    final local$billingAddress = _instance.billingAddress;
    return CopyWith$Input$MailingAddressInput(
        local$billingAddress, (e) => call(billingAddress: e));
  }
}

class _CopyWithStubImpl$Input$CartDirectPaymentMethodInput<TRes>
    implements CopyWith$Input$CartDirectPaymentMethodInput<TRes> {
  _CopyWithStubImpl$Input$CartDirectPaymentMethodInput(this._res);

  TRes _res;

  call({
    Input$MailingAddressInput? billingAddress,
    String? sessionId,
    Enum$CartCardSource? cardSource,
  }) =>
      _res;

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);
}

class Input$CartFreePaymentMethodInput {
  factory Input$CartFreePaymentMethodInput(
          {required Input$MailingAddressInput billingAddress}) =>
      Input$CartFreePaymentMethodInput._({
        r'billingAddress': billingAddress,
      });

  Input$CartFreePaymentMethodInput._(this._$data);

  factory Input$CartFreePaymentMethodInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$billingAddress = data['billingAddress'];
    result$data['billingAddress'] = Input$MailingAddressInput.fromJson(
        (l$billingAddress as Map<String, dynamic>));
    return Input$CartFreePaymentMethodInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MailingAddressInput get billingAddress =>
      (_$data['billingAddress'] as Input$MailingAddressInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$billingAddress = billingAddress;
    result$data['billingAddress'] = l$billingAddress.toJson();
    return result$data;
  }

  CopyWith$Input$CartFreePaymentMethodInput<Input$CartFreePaymentMethodInput>
      get copyWith => CopyWith$Input$CartFreePaymentMethodInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartFreePaymentMethodInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddress = billingAddress;
    final lOther$billingAddress = other.billingAddress;
    if (l$billingAddress != lOther$billingAddress) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$billingAddress = billingAddress;
    return Object.hashAll([l$billingAddress]);
  }
}

abstract class CopyWith$Input$CartFreePaymentMethodInput<TRes> {
  factory CopyWith$Input$CartFreePaymentMethodInput(
    Input$CartFreePaymentMethodInput instance,
    TRes Function(Input$CartFreePaymentMethodInput) then,
  ) = _CopyWithImpl$Input$CartFreePaymentMethodInput;

  factory CopyWith$Input$CartFreePaymentMethodInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartFreePaymentMethodInput;

  TRes call({Input$MailingAddressInput? billingAddress});
  CopyWith$Input$MailingAddressInput<TRes> get billingAddress;
}

class _CopyWithImpl$Input$CartFreePaymentMethodInput<TRes>
    implements CopyWith$Input$CartFreePaymentMethodInput<TRes> {
  _CopyWithImpl$Input$CartFreePaymentMethodInput(
    this._instance,
    this._then,
  );

  final Input$CartFreePaymentMethodInput _instance;

  final TRes Function(Input$CartFreePaymentMethodInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? billingAddress = _undefined}) =>
      _then(Input$CartFreePaymentMethodInput._({
        ..._instance._$data,
        if (billingAddress != _undefined && billingAddress != null)
          'billingAddress': (billingAddress as Input$MailingAddressInput),
      }));

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress {
    final local$billingAddress = _instance.billingAddress;
    return CopyWith$Input$MailingAddressInput(
        local$billingAddress, (e) => call(billingAddress: e));
  }
}

class _CopyWithStubImpl$Input$CartFreePaymentMethodInput<TRes>
    implements CopyWith$Input$CartFreePaymentMethodInput<TRes> {
  _CopyWithStubImpl$Input$CartFreePaymentMethodInput(this._res);

  TRes _res;

  call({Input$MailingAddressInput? billingAddress}) => _res;

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);
}

class Input$CartInput {
  factory Input$CartInput({
    List<Input$AttributeInput>? attributes,
    List<Input$CartLineInput>? lines,
    List<String>? discountCodes,
    String? note,
    Input$CartBuyerIdentityInput? buyerIdentity,
    List<Input$CartInputMetafieldInput>? metafields,
  }) =>
      Input$CartInput._({
        if (attributes != null) r'attributes': attributes,
        if (lines != null) r'lines': lines,
        if (discountCodes != null) r'discountCodes': discountCodes,
        if (note != null) r'note': note,
        if (buyerIdentity != null) r'buyerIdentity': buyerIdentity,
        if (metafields != null) r'metafields': metafields,
      });

  Input$CartInput._(this._$data);

  factory Input$CartInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('attributes')) {
      final l$attributes = data['attributes'];
      result$data['attributes'] = (l$attributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('lines')) {
      final l$lines = data['lines'];
      result$data['lines'] = (l$lines as List<dynamic>?)
          ?.map(
              (e) => Input$CartLineInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('discountCodes')) {
      final l$discountCodes = data['discountCodes'];
      result$data['discountCodes'] = (l$discountCodes as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList();
    }
    if (data.containsKey('note')) {
      final l$note = data['note'];
      result$data['note'] = (l$note as String?);
    }
    if (data.containsKey('buyerIdentity')) {
      final l$buyerIdentity = data['buyerIdentity'];
      result$data['buyerIdentity'] = l$buyerIdentity == null
          ? null
          : Input$CartBuyerIdentityInput.fromJson(
              (l$buyerIdentity as Map<String, dynamic>));
    }
    if (data.containsKey('metafields')) {
      final l$metafields = data['metafields'];
      result$data['metafields'] = (l$metafields as List<dynamic>?)
          ?.map((e) => Input$CartInputMetafieldInput.fromJson(
              (e as Map<String, dynamic>)))
          .toList();
    }
    return Input$CartInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$AttributeInput>? get attributes =>
      (_$data['attributes'] as List<Input$AttributeInput>?);

  List<Input$CartLineInput>? get lines =>
      (_$data['lines'] as List<Input$CartLineInput>?);

  List<String>? get discountCodes => (_$data['discountCodes'] as List<String>?);

  String? get note => (_$data['note'] as String?);

  Input$CartBuyerIdentityInput? get buyerIdentity =>
      (_$data['buyerIdentity'] as Input$CartBuyerIdentityInput?);

  List<Input$CartInputMetafieldInput>? get metafields =>
      (_$data['metafields'] as List<Input$CartInputMetafieldInput>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('attributes')) {
      final l$attributes = attributes;
      result$data['attributes'] = l$attributes?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('lines')) {
      final l$lines = lines;
      result$data['lines'] = l$lines?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('discountCodes')) {
      final l$discountCodes = discountCodes;
      result$data['discountCodes'] = l$discountCodes?.map((e) => e).toList();
    }
    if (_$data.containsKey('note')) {
      final l$note = note;
      result$data['note'] = l$note;
    }
    if (_$data.containsKey('buyerIdentity')) {
      final l$buyerIdentity = buyerIdentity;
      result$data['buyerIdentity'] = l$buyerIdentity?.toJson();
    }
    if (_$data.containsKey('metafields')) {
      final l$metafields = metafields;
      result$data['metafields'] = l$metafields?.map((e) => e.toJson()).toList();
    }
    return result$data;
  }

  CopyWith$Input$CartInput<Input$CartInput> get copyWith =>
      CopyWith$Input$CartInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartInput) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (_$data.containsKey('attributes') !=
        other._$data.containsKey('attributes')) {
      return false;
    }
    if (l$attributes != null && lOther$attributes != null) {
      if (l$attributes.length != lOther$attributes.length) {
        return false;
      }
      for (int i = 0; i < l$attributes.length; i++) {
        final l$attributes$entry = l$attributes[i];
        final lOther$attributes$entry = lOther$attributes[i];
        if (l$attributes$entry != lOther$attributes$entry) {
          return false;
        }
      }
    } else if (l$attributes != lOther$attributes) {
      return false;
    }
    final l$lines = lines;
    final lOther$lines = other.lines;
    if (_$data.containsKey('lines') != other._$data.containsKey('lines')) {
      return false;
    }
    if (l$lines != null && lOther$lines != null) {
      if (l$lines.length != lOther$lines.length) {
        return false;
      }
      for (int i = 0; i < l$lines.length; i++) {
        final l$lines$entry = l$lines[i];
        final lOther$lines$entry = lOther$lines[i];
        if (l$lines$entry != lOther$lines$entry) {
          return false;
        }
      }
    } else if (l$lines != lOther$lines) {
      return false;
    }
    final l$discountCodes = discountCodes;
    final lOther$discountCodes = other.discountCodes;
    if (_$data.containsKey('discountCodes') !=
        other._$data.containsKey('discountCodes')) {
      return false;
    }
    if (l$discountCodes != null && lOther$discountCodes != null) {
      if (l$discountCodes.length != lOther$discountCodes.length) {
        return false;
      }
      for (int i = 0; i < l$discountCodes.length; i++) {
        final l$discountCodes$entry = l$discountCodes[i];
        final lOther$discountCodes$entry = lOther$discountCodes[i];
        if (l$discountCodes$entry != lOther$discountCodes$entry) {
          return false;
        }
      }
    } else if (l$discountCodes != lOther$discountCodes) {
      return false;
    }
    final l$note = note;
    final lOther$note = other.note;
    if (_$data.containsKey('note') != other._$data.containsKey('note')) {
      return false;
    }
    if (l$note != lOther$note) {
      return false;
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (_$data.containsKey('buyerIdentity') !=
        other._$data.containsKey('buyerIdentity')) {
      return false;
    }
    if (l$buyerIdentity != lOther$buyerIdentity) {
      return false;
    }
    final l$metafields = metafields;
    final lOther$metafields = other.metafields;
    if (_$data.containsKey('metafields') !=
        other._$data.containsKey('metafields')) {
      return false;
    }
    if (l$metafields != null && lOther$metafields != null) {
      if (l$metafields.length != lOther$metafields.length) {
        return false;
      }
      for (int i = 0; i < l$metafields.length; i++) {
        final l$metafields$entry = l$metafields[i];
        final lOther$metafields$entry = lOther$metafields[i];
        if (l$metafields$entry != lOther$metafields$entry) {
          return false;
        }
      }
    } else if (l$metafields != lOther$metafields) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$attributes = attributes;
    final l$lines = lines;
    final l$discountCodes = discountCodes;
    final l$note = note;
    final l$buyerIdentity = buyerIdentity;
    final l$metafields = metafields;
    return Object.hashAll([
      _$data.containsKey('attributes')
          ? l$attributes == null
              ? null
              : Object.hashAll(l$attributes.map((v) => v))
          : const {},
      _$data.containsKey('lines')
          ? l$lines == null
              ? null
              : Object.hashAll(l$lines.map((v) => v))
          : const {},
      _$data.containsKey('discountCodes')
          ? l$discountCodes == null
              ? null
              : Object.hashAll(l$discountCodes.map((v) => v))
          : const {},
      _$data.containsKey('note') ? l$note : const {},
      _$data.containsKey('buyerIdentity') ? l$buyerIdentity : const {},
      _$data.containsKey('metafields')
          ? l$metafields == null
              ? null
              : Object.hashAll(l$metafields.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartInput<TRes> {
  factory CopyWith$Input$CartInput(
    Input$CartInput instance,
    TRes Function(Input$CartInput) then,
  ) = _CopyWithImpl$Input$CartInput;

  factory CopyWith$Input$CartInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartInput;

  TRes call({
    List<Input$AttributeInput>? attributes,
    List<Input$CartLineInput>? lines,
    List<String>? discountCodes,
    String? note,
    Input$CartBuyerIdentityInput? buyerIdentity,
    List<Input$CartInputMetafieldInput>? metafields,
  });
  TRes attributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
  TRes lines(
      Iterable<Input$CartLineInput>? Function(
              Iterable<CopyWith$Input$CartLineInput<Input$CartLineInput>>?)
          _fn);
  CopyWith$Input$CartBuyerIdentityInput<TRes> get buyerIdentity;
  TRes metafields(
      Iterable<Input$CartInputMetafieldInput>? Function(
              Iterable<
                  CopyWith$Input$CartInputMetafieldInput<
                      Input$CartInputMetafieldInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CartInput<TRes>
    implements CopyWith$Input$CartInput<TRes> {
  _CopyWithImpl$Input$CartInput(
    this._instance,
    this._then,
  );

  final Input$CartInput _instance;

  final TRes Function(Input$CartInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? attributes = _undefined,
    Object? lines = _undefined,
    Object? discountCodes = _undefined,
    Object? note = _undefined,
    Object? buyerIdentity = _undefined,
    Object? metafields = _undefined,
  }) =>
      _then(Input$CartInput._({
        ..._instance._$data,
        if (attributes != _undefined)
          'attributes': (attributes as List<Input$AttributeInput>?),
        if (lines != _undefined) 'lines': (lines as List<Input$CartLineInput>?),
        if (discountCodes != _undefined)
          'discountCodes': (discountCodes as List<String>?),
        if (note != _undefined) 'note': (note as String?),
        if (buyerIdentity != _undefined)
          'buyerIdentity': (buyerIdentity as Input$CartBuyerIdentityInput?),
        if (metafields != _undefined)
          'metafields': (metafields as List<Input$CartInputMetafieldInput>?),
      }));

  TRes attributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          attributes: _fn(
              _instance.attributes?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());

  TRes lines(
          Iterable<Input$CartLineInput>? Function(
                  Iterable<CopyWith$Input$CartLineInput<Input$CartLineInput>>?)
              _fn) =>
      call(
          lines: _fn(_instance.lines?.map((e) => CopyWith$Input$CartLineInput(
                e,
                (i) => i,
              )))?.toList());

  CopyWith$Input$CartBuyerIdentityInput<TRes> get buyerIdentity {
    final local$buyerIdentity = _instance.buyerIdentity;
    return local$buyerIdentity == null
        ? CopyWith$Input$CartBuyerIdentityInput.stub(_then(_instance))
        : CopyWith$Input$CartBuyerIdentityInput(
            local$buyerIdentity, (e) => call(buyerIdentity: e));
  }

  TRes metafields(
          Iterable<Input$CartInputMetafieldInput>? Function(
                  Iterable<
                      CopyWith$Input$CartInputMetafieldInput<
                          Input$CartInputMetafieldInput>>?)
              _fn) =>
      call(
          metafields: _fn(_instance.metafields
              ?.map((e) => CopyWith$Input$CartInputMetafieldInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CartInput<TRes>
    implements CopyWith$Input$CartInput<TRes> {
  _CopyWithStubImpl$Input$CartInput(this._res);

  TRes _res;

  call({
    List<Input$AttributeInput>? attributes,
    List<Input$CartLineInput>? lines,
    List<String>? discountCodes,
    String? note,
    Input$CartBuyerIdentityInput? buyerIdentity,
    List<Input$CartInputMetafieldInput>? metafields,
  }) =>
      _res;

  attributes(_fn) => _res;

  lines(_fn) => _res;

  CopyWith$Input$CartBuyerIdentityInput<TRes> get buyerIdentity =>
      CopyWith$Input$CartBuyerIdentityInput.stub(_res);

  metafields(_fn) => _res;
}

class Input$CartInputMetafieldInput {
  factory Input$CartInputMetafieldInput({
    required String key,
    required String value,
    required String type,
  }) =>
      Input$CartInputMetafieldInput._({
        r'key': key,
        r'value': value,
        r'type': type,
      });

  Input$CartInputMetafieldInput._(this._$data);

  factory Input$CartInputMetafieldInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$key = data['key'];
    result$data['key'] = (l$key as String);
    final l$value = data['value'];
    result$data['value'] = (l$value as String);
    final l$type = data['type'];
    result$data['type'] = (l$type as String);
    return Input$CartInputMetafieldInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get key => (_$data['key'] as String);

  String get value => (_$data['value'] as String);

  String get type => (_$data['type'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$key = key;
    result$data['key'] = l$key;
    final l$value = value;
    result$data['value'] = l$value;
    final l$type = type;
    result$data['type'] = l$type;
    return result$data;
  }

  CopyWith$Input$CartInputMetafieldInput<Input$CartInputMetafieldInput>
      get copyWith => CopyWith$Input$CartInputMetafieldInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartInputMetafieldInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$key = key;
    final l$value = value;
    final l$type = type;
    return Object.hashAll([
      l$key,
      l$value,
      l$type,
    ]);
  }
}

abstract class CopyWith$Input$CartInputMetafieldInput<TRes> {
  factory CopyWith$Input$CartInputMetafieldInput(
    Input$CartInputMetafieldInput instance,
    TRes Function(Input$CartInputMetafieldInput) then,
  ) = _CopyWithImpl$Input$CartInputMetafieldInput;

  factory CopyWith$Input$CartInputMetafieldInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartInputMetafieldInput;

  TRes call({
    String? key,
    String? value,
    String? type,
  });
}

class _CopyWithImpl$Input$CartInputMetafieldInput<TRes>
    implements CopyWith$Input$CartInputMetafieldInput<TRes> {
  _CopyWithImpl$Input$CartInputMetafieldInput(
    this._instance,
    this._then,
  );

  final Input$CartInputMetafieldInput _instance;

  final TRes Function(Input$CartInputMetafieldInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? key = _undefined,
    Object? value = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input$CartInputMetafieldInput._({
        ..._instance._$data,
        if (key != _undefined && key != null) 'key': (key as String),
        if (value != _undefined && value != null) 'value': (value as String),
        if (type != _undefined && type != null) 'type': (type as String),
      }));
}

class _CopyWithStubImpl$Input$CartInputMetafieldInput<TRes>
    implements CopyWith$Input$CartInputMetafieldInput<TRes> {
  _CopyWithStubImpl$Input$CartInputMetafieldInput(this._res);

  TRes _res;

  call({
    String? key,
    String? value,
    String? type,
  }) =>
      _res;
}

class Input$CartLineInput {
  factory Input$CartLineInput({
    List<Input$AttributeInput>? attributes,
    int? quantity,
    required String merchandiseId,
    String? sellingPlanId,
  }) =>
      Input$CartLineInput._({
        if (attributes != null) r'attributes': attributes,
        if (quantity != null) r'quantity': quantity,
        r'merchandiseId': merchandiseId,
        if (sellingPlanId != null) r'sellingPlanId': sellingPlanId,
      });

  Input$CartLineInput._(this._$data);

  factory Input$CartLineInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('attributes')) {
      final l$attributes = data['attributes'];
      result$data['attributes'] = (l$attributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('quantity')) {
      final l$quantity = data['quantity'];
      result$data['quantity'] = (l$quantity as int?);
    }
    final l$merchandiseId = data['merchandiseId'];
    result$data['merchandiseId'] = (l$merchandiseId as String);
    if (data.containsKey('sellingPlanId')) {
      final l$sellingPlanId = data['sellingPlanId'];
      result$data['sellingPlanId'] = (l$sellingPlanId as String?);
    }
    return Input$CartLineInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$AttributeInput>? get attributes =>
      (_$data['attributes'] as List<Input$AttributeInput>?);

  int? get quantity => (_$data['quantity'] as int?);

  String get merchandiseId => (_$data['merchandiseId'] as String);

  String? get sellingPlanId => (_$data['sellingPlanId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('attributes')) {
      final l$attributes = attributes;
      result$data['attributes'] = l$attributes?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('quantity')) {
      final l$quantity = quantity;
      result$data['quantity'] = l$quantity;
    }
    final l$merchandiseId = merchandiseId;
    result$data['merchandiseId'] = l$merchandiseId;
    if (_$data.containsKey('sellingPlanId')) {
      final l$sellingPlanId = sellingPlanId;
      result$data['sellingPlanId'] = l$sellingPlanId;
    }
    return result$data;
  }

  CopyWith$Input$CartLineInput<Input$CartLineInput> get copyWith =>
      CopyWith$Input$CartLineInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartLineInput) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (_$data.containsKey('attributes') !=
        other._$data.containsKey('attributes')) {
      return false;
    }
    if (l$attributes != null && lOther$attributes != null) {
      if (l$attributes.length != lOther$attributes.length) {
        return false;
      }
      for (int i = 0; i < l$attributes.length; i++) {
        final l$attributes$entry = l$attributes[i];
        final lOther$attributes$entry = lOther$attributes[i];
        if (l$attributes$entry != lOther$attributes$entry) {
          return false;
        }
      }
    } else if (l$attributes != lOther$attributes) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (_$data.containsKey('quantity') !=
        other._$data.containsKey('quantity')) {
      return false;
    }
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandiseId = merchandiseId;
    final lOther$merchandiseId = other.merchandiseId;
    if (l$merchandiseId != lOther$merchandiseId) {
      return false;
    }
    final l$sellingPlanId = sellingPlanId;
    final lOther$sellingPlanId = other.sellingPlanId;
    if (_$data.containsKey('sellingPlanId') !=
        other._$data.containsKey('sellingPlanId')) {
      return false;
    }
    if (l$sellingPlanId != lOther$sellingPlanId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$attributes = attributes;
    final l$quantity = quantity;
    final l$merchandiseId = merchandiseId;
    final l$sellingPlanId = sellingPlanId;
    return Object.hashAll([
      _$data.containsKey('attributes')
          ? l$attributes == null
              ? null
              : Object.hashAll(l$attributes.map((v) => v))
          : const {},
      _$data.containsKey('quantity') ? l$quantity : const {},
      l$merchandiseId,
      _$data.containsKey('sellingPlanId') ? l$sellingPlanId : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartLineInput<TRes> {
  factory CopyWith$Input$CartLineInput(
    Input$CartLineInput instance,
    TRes Function(Input$CartLineInput) then,
  ) = _CopyWithImpl$Input$CartLineInput;

  factory CopyWith$Input$CartLineInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartLineInput;

  TRes call({
    List<Input$AttributeInput>? attributes,
    int? quantity,
    String? merchandiseId,
    String? sellingPlanId,
  });
  TRes attributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CartLineInput<TRes>
    implements CopyWith$Input$CartLineInput<TRes> {
  _CopyWithImpl$Input$CartLineInput(
    this._instance,
    this._then,
  );

  final Input$CartLineInput _instance;

  final TRes Function(Input$CartLineInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? attributes = _undefined,
    Object? quantity = _undefined,
    Object? merchandiseId = _undefined,
    Object? sellingPlanId = _undefined,
  }) =>
      _then(Input$CartLineInput._({
        ..._instance._$data,
        if (attributes != _undefined)
          'attributes': (attributes as List<Input$AttributeInput>?),
        if (quantity != _undefined) 'quantity': (quantity as int?),
        if (merchandiseId != _undefined && merchandiseId != null)
          'merchandiseId': (merchandiseId as String),
        if (sellingPlanId != _undefined)
          'sellingPlanId': (sellingPlanId as String?),
      }));

  TRes attributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          attributes: _fn(
              _instance.attributes?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CartLineInput<TRes>
    implements CopyWith$Input$CartLineInput<TRes> {
  _CopyWithStubImpl$Input$CartLineInput(this._res);

  TRes _res;

  call({
    List<Input$AttributeInput>? attributes,
    int? quantity,
    String? merchandiseId,
    String? sellingPlanId,
  }) =>
      _res;

  attributes(_fn) => _res;
}

class Input$CartLineUpdateInput {
  factory Input$CartLineUpdateInput({
    required String id,
    int? quantity,
    String? merchandiseId,
    List<Input$AttributeInput>? attributes,
    String? sellingPlanId,
  }) =>
      Input$CartLineUpdateInput._({
        r'id': id,
        if (quantity != null) r'quantity': quantity,
        if (merchandiseId != null) r'merchandiseId': merchandiseId,
        if (attributes != null) r'attributes': attributes,
        if (sellingPlanId != null) r'sellingPlanId': sellingPlanId,
      });

  Input$CartLineUpdateInput._(this._$data);

  factory Input$CartLineUpdateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    if (data.containsKey('quantity')) {
      final l$quantity = data['quantity'];
      result$data['quantity'] = (l$quantity as int?);
    }
    if (data.containsKey('merchandiseId')) {
      final l$merchandiseId = data['merchandiseId'];
      result$data['merchandiseId'] = (l$merchandiseId as String?);
    }
    if (data.containsKey('attributes')) {
      final l$attributes = data['attributes'];
      result$data['attributes'] = (l$attributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('sellingPlanId')) {
      final l$sellingPlanId = data['sellingPlanId'];
      result$data['sellingPlanId'] = (l$sellingPlanId as String?);
    }
    return Input$CartLineUpdateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get id => (_$data['id'] as String);

  int? get quantity => (_$data['quantity'] as int?);

  String? get merchandiseId => (_$data['merchandiseId'] as String?);

  List<Input$AttributeInput>? get attributes =>
      (_$data['attributes'] as List<Input$AttributeInput>?);

  String? get sellingPlanId => (_$data['sellingPlanId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('quantity')) {
      final l$quantity = quantity;
      result$data['quantity'] = l$quantity;
    }
    if (_$data.containsKey('merchandiseId')) {
      final l$merchandiseId = merchandiseId;
      result$data['merchandiseId'] = l$merchandiseId;
    }
    if (_$data.containsKey('attributes')) {
      final l$attributes = attributes;
      result$data['attributes'] = l$attributes?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('sellingPlanId')) {
      final l$sellingPlanId = sellingPlanId;
      result$data['sellingPlanId'] = l$sellingPlanId;
    }
    return result$data;
  }

  CopyWith$Input$CartLineUpdateInput<Input$CartLineUpdateInput> get copyWith =>
      CopyWith$Input$CartLineUpdateInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartLineUpdateInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (_$data.containsKey('quantity') !=
        other._$data.containsKey('quantity')) {
      return false;
    }
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$merchandiseId = merchandiseId;
    final lOther$merchandiseId = other.merchandiseId;
    if (_$data.containsKey('merchandiseId') !=
        other._$data.containsKey('merchandiseId')) {
      return false;
    }
    if (l$merchandiseId != lOther$merchandiseId) {
      return false;
    }
    final l$attributes = attributes;
    final lOther$attributes = other.attributes;
    if (_$data.containsKey('attributes') !=
        other._$data.containsKey('attributes')) {
      return false;
    }
    if (l$attributes != null && lOther$attributes != null) {
      if (l$attributes.length != lOther$attributes.length) {
        return false;
      }
      for (int i = 0; i < l$attributes.length; i++) {
        final l$attributes$entry = l$attributes[i];
        final lOther$attributes$entry = lOther$attributes[i];
        if (l$attributes$entry != lOther$attributes$entry) {
          return false;
        }
      }
    } else if (l$attributes != lOther$attributes) {
      return false;
    }
    final l$sellingPlanId = sellingPlanId;
    final lOther$sellingPlanId = other.sellingPlanId;
    if (_$data.containsKey('sellingPlanId') !=
        other._$data.containsKey('sellingPlanId')) {
      return false;
    }
    if (l$sellingPlanId != lOther$sellingPlanId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$quantity = quantity;
    final l$merchandiseId = merchandiseId;
    final l$attributes = attributes;
    final l$sellingPlanId = sellingPlanId;
    return Object.hashAll([
      l$id,
      _$data.containsKey('quantity') ? l$quantity : const {},
      _$data.containsKey('merchandiseId') ? l$merchandiseId : const {},
      _$data.containsKey('attributes')
          ? l$attributes == null
              ? null
              : Object.hashAll(l$attributes.map((v) => v))
          : const {},
      _$data.containsKey('sellingPlanId') ? l$sellingPlanId : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartLineUpdateInput<TRes> {
  factory CopyWith$Input$CartLineUpdateInput(
    Input$CartLineUpdateInput instance,
    TRes Function(Input$CartLineUpdateInput) then,
  ) = _CopyWithImpl$Input$CartLineUpdateInput;

  factory CopyWith$Input$CartLineUpdateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartLineUpdateInput;

  TRes call({
    String? id,
    int? quantity,
    String? merchandiseId,
    List<Input$AttributeInput>? attributes,
    String? sellingPlanId,
  });
  TRes attributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CartLineUpdateInput<TRes>
    implements CopyWith$Input$CartLineUpdateInput<TRes> {
  _CopyWithImpl$Input$CartLineUpdateInput(
    this._instance,
    this._then,
  );

  final Input$CartLineUpdateInput _instance;

  final TRes Function(Input$CartLineUpdateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? quantity = _undefined,
    Object? merchandiseId = _undefined,
    Object? attributes = _undefined,
    Object? sellingPlanId = _undefined,
  }) =>
      _then(Input$CartLineUpdateInput._({
        ..._instance._$data,
        if (id != _undefined && id != null) 'id': (id as String),
        if (quantity != _undefined) 'quantity': (quantity as int?),
        if (merchandiseId != _undefined)
          'merchandiseId': (merchandiseId as String?),
        if (attributes != _undefined)
          'attributes': (attributes as List<Input$AttributeInput>?),
        if (sellingPlanId != _undefined)
          'sellingPlanId': (sellingPlanId as String?),
      }));

  TRes attributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          attributes: _fn(
              _instance.attributes?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CartLineUpdateInput<TRes>
    implements CopyWith$Input$CartLineUpdateInput<TRes> {
  _CopyWithStubImpl$Input$CartLineUpdateInput(this._res);

  TRes _res;

  call({
    String? id,
    int? quantity,
    String? merchandiseId,
    List<Input$AttributeInput>? attributes,
    String? sellingPlanId,
  }) =>
      _res;

  attributes(_fn) => _res;
}

class Input$CartMetafieldDeleteInput {
  factory Input$CartMetafieldDeleteInput({
    required String ownerId,
    required String key,
  }) =>
      Input$CartMetafieldDeleteInput._({
        r'ownerId': ownerId,
        r'key': key,
      });

  Input$CartMetafieldDeleteInput._(this._$data);

  factory Input$CartMetafieldDeleteInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$ownerId = data['ownerId'];
    result$data['ownerId'] = (l$ownerId as String);
    final l$key = data['key'];
    result$data['key'] = (l$key as String);
    return Input$CartMetafieldDeleteInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get ownerId => (_$data['ownerId'] as String);

  String get key => (_$data['key'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$ownerId = ownerId;
    result$data['ownerId'] = l$ownerId;
    final l$key = key;
    result$data['key'] = l$key;
    return result$data;
  }

  CopyWith$Input$CartMetafieldDeleteInput<Input$CartMetafieldDeleteInput>
      get copyWith => CopyWith$Input$CartMetafieldDeleteInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartMetafieldDeleteInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$ownerId = ownerId;
    final lOther$ownerId = other.ownerId;
    if (l$ownerId != lOther$ownerId) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$ownerId = ownerId;
    final l$key = key;
    return Object.hashAll([
      l$ownerId,
      l$key,
    ]);
  }
}

abstract class CopyWith$Input$CartMetafieldDeleteInput<TRes> {
  factory CopyWith$Input$CartMetafieldDeleteInput(
    Input$CartMetafieldDeleteInput instance,
    TRes Function(Input$CartMetafieldDeleteInput) then,
  ) = _CopyWithImpl$Input$CartMetafieldDeleteInput;

  factory CopyWith$Input$CartMetafieldDeleteInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartMetafieldDeleteInput;

  TRes call({
    String? ownerId,
    String? key,
  });
}

class _CopyWithImpl$Input$CartMetafieldDeleteInput<TRes>
    implements CopyWith$Input$CartMetafieldDeleteInput<TRes> {
  _CopyWithImpl$Input$CartMetafieldDeleteInput(
    this._instance,
    this._then,
  );

  final Input$CartMetafieldDeleteInput _instance;

  final TRes Function(Input$CartMetafieldDeleteInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? ownerId = _undefined,
    Object? key = _undefined,
  }) =>
      _then(Input$CartMetafieldDeleteInput._({
        ..._instance._$data,
        if (ownerId != _undefined && ownerId != null)
          'ownerId': (ownerId as String),
        if (key != _undefined && key != null) 'key': (key as String),
      }));
}

class _CopyWithStubImpl$Input$CartMetafieldDeleteInput<TRes>
    implements CopyWith$Input$CartMetafieldDeleteInput<TRes> {
  _CopyWithStubImpl$Input$CartMetafieldDeleteInput(this._res);

  TRes _res;

  call({
    String? ownerId,
    String? key,
  }) =>
      _res;
}

class Input$CartMetafieldsSetInput {
  factory Input$CartMetafieldsSetInput({
    required String ownerId,
    required String key,
    required String value,
    required String type,
  }) =>
      Input$CartMetafieldsSetInput._({
        r'ownerId': ownerId,
        r'key': key,
        r'value': value,
        r'type': type,
      });

  Input$CartMetafieldsSetInput._(this._$data);

  factory Input$CartMetafieldsSetInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$ownerId = data['ownerId'];
    result$data['ownerId'] = (l$ownerId as String);
    final l$key = data['key'];
    result$data['key'] = (l$key as String);
    final l$value = data['value'];
    result$data['value'] = (l$value as String);
    final l$type = data['type'];
    result$data['type'] = (l$type as String);
    return Input$CartMetafieldsSetInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get ownerId => (_$data['ownerId'] as String);

  String get key => (_$data['key'] as String);

  String get value => (_$data['value'] as String);

  String get type => (_$data['type'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$ownerId = ownerId;
    result$data['ownerId'] = l$ownerId;
    final l$key = key;
    result$data['key'] = l$key;
    final l$value = value;
    result$data['value'] = l$value;
    final l$type = type;
    result$data['type'] = l$type;
    return result$data;
  }

  CopyWith$Input$CartMetafieldsSetInput<Input$CartMetafieldsSetInput>
      get copyWith => CopyWith$Input$CartMetafieldsSetInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartMetafieldsSetInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$ownerId = ownerId;
    final lOther$ownerId = other.ownerId;
    if (l$ownerId != lOther$ownerId) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$ownerId = ownerId;
    final l$key = key;
    final l$value = value;
    final l$type = type;
    return Object.hashAll([
      l$ownerId,
      l$key,
      l$value,
      l$type,
    ]);
  }
}

abstract class CopyWith$Input$CartMetafieldsSetInput<TRes> {
  factory CopyWith$Input$CartMetafieldsSetInput(
    Input$CartMetafieldsSetInput instance,
    TRes Function(Input$CartMetafieldsSetInput) then,
  ) = _CopyWithImpl$Input$CartMetafieldsSetInput;

  factory CopyWith$Input$CartMetafieldsSetInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartMetafieldsSetInput;

  TRes call({
    String? ownerId,
    String? key,
    String? value,
    String? type,
  });
}

class _CopyWithImpl$Input$CartMetafieldsSetInput<TRes>
    implements CopyWith$Input$CartMetafieldsSetInput<TRes> {
  _CopyWithImpl$Input$CartMetafieldsSetInput(
    this._instance,
    this._then,
  );

  final Input$CartMetafieldsSetInput _instance;

  final TRes Function(Input$CartMetafieldsSetInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? ownerId = _undefined,
    Object? key = _undefined,
    Object? value = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input$CartMetafieldsSetInput._({
        ..._instance._$data,
        if (ownerId != _undefined && ownerId != null)
          'ownerId': (ownerId as String),
        if (key != _undefined && key != null) 'key': (key as String),
        if (value != _undefined && value != null) 'value': (value as String),
        if (type != _undefined && type != null) 'type': (type as String),
      }));
}

class _CopyWithStubImpl$Input$CartMetafieldsSetInput<TRes>
    implements CopyWith$Input$CartMetafieldsSetInput<TRes> {
  _CopyWithStubImpl$Input$CartMetafieldsSetInput(this._res);

  TRes _res;

  call({
    String? ownerId,
    String? key,
    String? value,
    String? type,
  }) =>
      _res;
}

class Input$CartPaymentInput {
  factory Input$CartPaymentInput({
    required Input$MoneyInput amount,
    String? sourceIdentifier,
    Input$CartFreePaymentMethodInput? freePaymentMethod,
    Input$CartDirectPaymentMethodInput? directPaymentMethod,
    Input$CartWalletPaymentMethodInput? walletPaymentMethod,
  }) =>
      Input$CartPaymentInput._({
        r'amount': amount,
        if (sourceIdentifier != null) r'sourceIdentifier': sourceIdentifier,
        if (freePaymentMethod != null) r'freePaymentMethod': freePaymentMethod,
        if (directPaymentMethod != null)
          r'directPaymentMethod': directPaymentMethod,
        if (walletPaymentMethod != null)
          r'walletPaymentMethod': walletPaymentMethod,
      });

  Input$CartPaymentInput._(this._$data);

  factory Input$CartPaymentInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$amount = data['amount'];
    result$data['amount'] =
        Input$MoneyInput.fromJson((l$amount as Map<String, dynamic>));
    if (data.containsKey('sourceIdentifier')) {
      final l$sourceIdentifier = data['sourceIdentifier'];
      result$data['sourceIdentifier'] = (l$sourceIdentifier as String?);
    }
    if (data.containsKey('freePaymentMethod')) {
      final l$freePaymentMethod = data['freePaymentMethod'];
      result$data['freePaymentMethod'] = l$freePaymentMethod == null
          ? null
          : Input$CartFreePaymentMethodInput.fromJson(
              (l$freePaymentMethod as Map<String, dynamic>));
    }
    if (data.containsKey('directPaymentMethod')) {
      final l$directPaymentMethod = data['directPaymentMethod'];
      result$data['directPaymentMethod'] = l$directPaymentMethod == null
          ? null
          : Input$CartDirectPaymentMethodInput.fromJson(
              (l$directPaymentMethod as Map<String, dynamic>));
    }
    if (data.containsKey('walletPaymentMethod')) {
      final l$walletPaymentMethod = data['walletPaymentMethod'];
      result$data['walletPaymentMethod'] = l$walletPaymentMethod == null
          ? null
          : Input$CartWalletPaymentMethodInput.fromJson(
              (l$walletPaymentMethod as Map<String, dynamic>));
    }
    return Input$CartPaymentInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MoneyInput get amount => (_$data['amount'] as Input$MoneyInput);

  String? get sourceIdentifier => (_$data['sourceIdentifier'] as String?);

  Input$CartFreePaymentMethodInput? get freePaymentMethod =>
      (_$data['freePaymentMethod'] as Input$CartFreePaymentMethodInput?);

  Input$CartDirectPaymentMethodInput? get directPaymentMethod =>
      (_$data['directPaymentMethod'] as Input$CartDirectPaymentMethodInput?);

  Input$CartWalletPaymentMethodInput? get walletPaymentMethod =>
      (_$data['walletPaymentMethod'] as Input$CartWalletPaymentMethodInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$amount = amount;
    result$data['amount'] = l$amount.toJson();
    if (_$data.containsKey('sourceIdentifier')) {
      final l$sourceIdentifier = sourceIdentifier;
      result$data['sourceIdentifier'] = l$sourceIdentifier;
    }
    if (_$data.containsKey('freePaymentMethod')) {
      final l$freePaymentMethod = freePaymentMethod;
      result$data['freePaymentMethod'] = l$freePaymentMethod?.toJson();
    }
    if (_$data.containsKey('directPaymentMethod')) {
      final l$directPaymentMethod = directPaymentMethod;
      result$data['directPaymentMethod'] = l$directPaymentMethod?.toJson();
    }
    if (_$data.containsKey('walletPaymentMethod')) {
      final l$walletPaymentMethod = walletPaymentMethod;
      result$data['walletPaymentMethod'] = l$walletPaymentMethod?.toJson();
    }
    return result$data;
  }

  CopyWith$Input$CartPaymentInput<Input$CartPaymentInput> get copyWith =>
      CopyWith$Input$CartPaymentInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartPaymentInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$sourceIdentifier = sourceIdentifier;
    final lOther$sourceIdentifier = other.sourceIdentifier;
    if (_$data.containsKey('sourceIdentifier') !=
        other._$data.containsKey('sourceIdentifier')) {
      return false;
    }
    if (l$sourceIdentifier != lOther$sourceIdentifier) {
      return false;
    }
    final l$freePaymentMethod = freePaymentMethod;
    final lOther$freePaymentMethod = other.freePaymentMethod;
    if (_$data.containsKey('freePaymentMethod') !=
        other._$data.containsKey('freePaymentMethod')) {
      return false;
    }
    if (l$freePaymentMethod != lOther$freePaymentMethod) {
      return false;
    }
    final l$directPaymentMethod = directPaymentMethod;
    final lOther$directPaymentMethod = other.directPaymentMethod;
    if (_$data.containsKey('directPaymentMethod') !=
        other._$data.containsKey('directPaymentMethod')) {
      return false;
    }
    if (l$directPaymentMethod != lOther$directPaymentMethod) {
      return false;
    }
    final l$walletPaymentMethod = walletPaymentMethod;
    final lOther$walletPaymentMethod = other.walletPaymentMethod;
    if (_$data.containsKey('walletPaymentMethod') !=
        other._$data.containsKey('walletPaymentMethod')) {
      return false;
    }
    if (l$walletPaymentMethod != lOther$walletPaymentMethod) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$sourceIdentifier = sourceIdentifier;
    final l$freePaymentMethod = freePaymentMethod;
    final l$directPaymentMethod = directPaymentMethod;
    final l$walletPaymentMethod = walletPaymentMethod;
    return Object.hashAll([
      l$amount,
      _$data.containsKey('sourceIdentifier') ? l$sourceIdentifier : const {},
      _$data.containsKey('freePaymentMethod') ? l$freePaymentMethod : const {},
      _$data.containsKey('directPaymentMethod')
          ? l$directPaymentMethod
          : const {},
      _$data.containsKey('walletPaymentMethod')
          ? l$walletPaymentMethod
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartPaymentInput<TRes> {
  factory CopyWith$Input$CartPaymentInput(
    Input$CartPaymentInput instance,
    TRes Function(Input$CartPaymentInput) then,
  ) = _CopyWithImpl$Input$CartPaymentInput;

  factory CopyWith$Input$CartPaymentInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartPaymentInput;

  TRes call({
    Input$MoneyInput? amount,
    String? sourceIdentifier,
    Input$CartFreePaymentMethodInput? freePaymentMethod,
    Input$CartDirectPaymentMethodInput? directPaymentMethod,
    Input$CartWalletPaymentMethodInput? walletPaymentMethod,
  });
  CopyWith$Input$MoneyInput<TRes> get amount;
  CopyWith$Input$CartFreePaymentMethodInput<TRes> get freePaymentMethod;
  CopyWith$Input$CartDirectPaymentMethodInput<TRes> get directPaymentMethod;
  CopyWith$Input$CartWalletPaymentMethodInput<TRes> get walletPaymentMethod;
}

class _CopyWithImpl$Input$CartPaymentInput<TRes>
    implements CopyWith$Input$CartPaymentInput<TRes> {
  _CopyWithImpl$Input$CartPaymentInput(
    this._instance,
    this._then,
  );

  final Input$CartPaymentInput _instance;

  final TRes Function(Input$CartPaymentInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? sourceIdentifier = _undefined,
    Object? freePaymentMethod = _undefined,
    Object? directPaymentMethod = _undefined,
    Object? walletPaymentMethod = _undefined,
  }) =>
      _then(Input$CartPaymentInput._({
        ..._instance._$data,
        if (amount != _undefined && amount != null)
          'amount': (amount as Input$MoneyInput),
        if (sourceIdentifier != _undefined)
          'sourceIdentifier': (sourceIdentifier as String?),
        if (freePaymentMethod != _undefined)
          'freePaymentMethod':
              (freePaymentMethod as Input$CartFreePaymentMethodInput?),
        if (directPaymentMethod != _undefined)
          'directPaymentMethod':
              (directPaymentMethod as Input$CartDirectPaymentMethodInput?),
        if (walletPaymentMethod != _undefined)
          'walletPaymentMethod':
              (walletPaymentMethod as Input$CartWalletPaymentMethodInput?),
      }));

  CopyWith$Input$MoneyInput<TRes> get amount {
    final local$amount = _instance.amount;
    return CopyWith$Input$MoneyInput(local$amount, (e) => call(amount: e));
  }

  CopyWith$Input$CartFreePaymentMethodInput<TRes> get freePaymentMethod {
    final local$freePaymentMethod = _instance.freePaymentMethod;
    return local$freePaymentMethod == null
        ? CopyWith$Input$CartFreePaymentMethodInput.stub(_then(_instance))
        : CopyWith$Input$CartFreePaymentMethodInput(
            local$freePaymentMethod, (e) => call(freePaymentMethod: e));
  }

  CopyWith$Input$CartDirectPaymentMethodInput<TRes> get directPaymentMethod {
    final local$directPaymentMethod = _instance.directPaymentMethod;
    return local$directPaymentMethod == null
        ? CopyWith$Input$CartDirectPaymentMethodInput.stub(_then(_instance))
        : CopyWith$Input$CartDirectPaymentMethodInput(
            local$directPaymentMethod, (e) => call(directPaymentMethod: e));
  }

  CopyWith$Input$CartWalletPaymentMethodInput<TRes> get walletPaymentMethod {
    final local$walletPaymentMethod = _instance.walletPaymentMethod;
    return local$walletPaymentMethod == null
        ? CopyWith$Input$CartWalletPaymentMethodInput.stub(_then(_instance))
        : CopyWith$Input$CartWalletPaymentMethodInput(
            local$walletPaymentMethod, (e) => call(walletPaymentMethod: e));
  }
}

class _CopyWithStubImpl$Input$CartPaymentInput<TRes>
    implements CopyWith$Input$CartPaymentInput<TRes> {
  _CopyWithStubImpl$Input$CartPaymentInput(this._res);

  TRes _res;

  call({
    Input$MoneyInput? amount,
    String? sourceIdentifier,
    Input$CartFreePaymentMethodInput? freePaymentMethod,
    Input$CartDirectPaymentMethodInput? directPaymentMethod,
    Input$CartWalletPaymentMethodInput? walletPaymentMethod,
  }) =>
      _res;

  CopyWith$Input$MoneyInput<TRes> get amount =>
      CopyWith$Input$MoneyInput.stub(_res);

  CopyWith$Input$CartFreePaymentMethodInput<TRes> get freePaymentMethod =>
      CopyWith$Input$CartFreePaymentMethodInput.stub(_res);

  CopyWith$Input$CartDirectPaymentMethodInput<TRes> get directPaymentMethod =>
      CopyWith$Input$CartDirectPaymentMethodInput.stub(_res);

  CopyWith$Input$CartWalletPaymentMethodInput<TRes> get walletPaymentMethod =>
      CopyWith$Input$CartWalletPaymentMethodInput.stub(_res);
}

class Input$CartSelectedDeliveryOptionInput {
  factory Input$CartSelectedDeliveryOptionInput({
    required String deliveryGroupId,
    required String deliveryOptionHandle,
  }) =>
      Input$CartSelectedDeliveryOptionInput._({
        r'deliveryGroupId': deliveryGroupId,
        r'deliveryOptionHandle': deliveryOptionHandle,
      });

  Input$CartSelectedDeliveryOptionInput._(this._$data);

  factory Input$CartSelectedDeliveryOptionInput.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$deliveryGroupId = data['deliveryGroupId'];
    result$data['deliveryGroupId'] = (l$deliveryGroupId as String);
    final l$deliveryOptionHandle = data['deliveryOptionHandle'];
    result$data['deliveryOptionHandle'] = (l$deliveryOptionHandle as String);
    return Input$CartSelectedDeliveryOptionInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryGroupId => (_$data['deliveryGroupId'] as String);

  String get deliveryOptionHandle => (_$data['deliveryOptionHandle'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryGroupId = deliveryGroupId;
    result$data['deliveryGroupId'] = l$deliveryGroupId;
    final l$deliveryOptionHandle = deliveryOptionHandle;
    result$data['deliveryOptionHandle'] = l$deliveryOptionHandle;
    return result$data;
  }

  CopyWith$Input$CartSelectedDeliveryOptionInput<
          Input$CartSelectedDeliveryOptionInput>
      get copyWith => CopyWith$Input$CartSelectedDeliveryOptionInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartSelectedDeliveryOptionInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryGroupId = deliveryGroupId;
    final lOther$deliveryGroupId = other.deliveryGroupId;
    if (l$deliveryGroupId != lOther$deliveryGroupId) {
      return false;
    }
    final l$deliveryOptionHandle = deliveryOptionHandle;
    final lOther$deliveryOptionHandle = other.deliveryOptionHandle;
    if (l$deliveryOptionHandle != lOther$deliveryOptionHandle) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deliveryGroupId = deliveryGroupId;
    final l$deliveryOptionHandle = deliveryOptionHandle;
    return Object.hashAll([
      l$deliveryGroupId,
      l$deliveryOptionHandle,
    ]);
  }
}

abstract class CopyWith$Input$CartSelectedDeliveryOptionInput<TRes> {
  factory CopyWith$Input$CartSelectedDeliveryOptionInput(
    Input$CartSelectedDeliveryOptionInput instance,
    TRes Function(Input$CartSelectedDeliveryOptionInput) then,
  ) = _CopyWithImpl$Input$CartSelectedDeliveryOptionInput;

  factory CopyWith$Input$CartSelectedDeliveryOptionInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartSelectedDeliveryOptionInput;

  TRes call({
    String? deliveryGroupId,
    String? deliveryOptionHandle,
  });
}

class _CopyWithImpl$Input$CartSelectedDeliveryOptionInput<TRes>
    implements CopyWith$Input$CartSelectedDeliveryOptionInput<TRes> {
  _CopyWithImpl$Input$CartSelectedDeliveryOptionInput(
    this._instance,
    this._then,
  );

  final Input$CartSelectedDeliveryOptionInput _instance;

  final TRes Function(Input$CartSelectedDeliveryOptionInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deliveryGroupId = _undefined,
    Object? deliveryOptionHandle = _undefined,
  }) =>
      _then(Input$CartSelectedDeliveryOptionInput._({
        ..._instance._$data,
        if (deliveryGroupId != _undefined && deliveryGroupId != null)
          'deliveryGroupId': (deliveryGroupId as String),
        if (deliveryOptionHandle != _undefined && deliveryOptionHandle != null)
          'deliveryOptionHandle': (deliveryOptionHandle as String),
      }));
}

class _CopyWithStubImpl$Input$CartSelectedDeliveryOptionInput<TRes>
    implements CopyWith$Input$CartSelectedDeliveryOptionInput<TRes> {
  _CopyWithStubImpl$Input$CartSelectedDeliveryOptionInput(this._res);

  TRes _res;

  call({
    String? deliveryGroupId,
    String? deliveryOptionHandle,
  }) =>
      _res;
}

class Input$CartWalletPaymentMethodInput {
  factory Input$CartWalletPaymentMethodInput({
    Input$ApplePayWalletContentInput? applePayWalletContent,
    Input$ShopPayWalletContentInput? shopPayWalletContent,
  }) =>
      Input$CartWalletPaymentMethodInput._({
        if (applePayWalletContent != null)
          r'applePayWalletContent': applePayWalletContent,
        if (shopPayWalletContent != null)
          r'shopPayWalletContent': shopPayWalletContent,
      });

  Input$CartWalletPaymentMethodInput._(this._$data);

  factory Input$CartWalletPaymentMethodInput.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('applePayWalletContent')) {
      final l$applePayWalletContent = data['applePayWalletContent'];
      result$data['applePayWalletContent'] = l$applePayWalletContent == null
          ? null
          : Input$ApplePayWalletContentInput.fromJson(
              (l$applePayWalletContent as Map<String, dynamic>));
    }
    if (data.containsKey('shopPayWalletContent')) {
      final l$shopPayWalletContent = data['shopPayWalletContent'];
      result$data['shopPayWalletContent'] = l$shopPayWalletContent == null
          ? null
          : Input$ShopPayWalletContentInput.fromJson(
              (l$shopPayWalletContent as Map<String, dynamic>));
    }
    return Input$CartWalletPaymentMethodInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$ApplePayWalletContentInput? get applePayWalletContent =>
      (_$data['applePayWalletContent'] as Input$ApplePayWalletContentInput?);

  Input$ShopPayWalletContentInput? get shopPayWalletContent =>
      (_$data['shopPayWalletContent'] as Input$ShopPayWalletContentInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('applePayWalletContent')) {
      final l$applePayWalletContent = applePayWalletContent;
      result$data['applePayWalletContent'] = l$applePayWalletContent?.toJson();
    }
    if (_$data.containsKey('shopPayWalletContent')) {
      final l$shopPayWalletContent = shopPayWalletContent;
      result$data['shopPayWalletContent'] = l$shopPayWalletContent?.toJson();
    }
    return result$data;
  }

  CopyWith$Input$CartWalletPaymentMethodInput<
          Input$CartWalletPaymentMethodInput>
      get copyWith => CopyWith$Input$CartWalletPaymentMethodInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CartWalletPaymentMethodInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$applePayWalletContent = applePayWalletContent;
    final lOther$applePayWalletContent = other.applePayWalletContent;
    if (_$data.containsKey('applePayWalletContent') !=
        other._$data.containsKey('applePayWalletContent')) {
      return false;
    }
    if (l$applePayWalletContent != lOther$applePayWalletContent) {
      return false;
    }
    final l$shopPayWalletContent = shopPayWalletContent;
    final lOther$shopPayWalletContent = other.shopPayWalletContent;
    if (_$data.containsKey('shopPayWalletContent') !=
        other._$data.containsKey('shopPayWalletContent')) {
      return false;
    }
    if (l$shopPayWalletContent != lOther$shopPayWalletContent) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$applePayWalletContent = applePayWalletContent;
    final l$shopPayWalletContent = shopPayWalletContent;
    return Object.hashAll([
      _$data.containsKey('applePayWalletContent')
          ? l$applePayWalletContent
          : const {},
      _$data.containsKey('shopPayWalletContent')
          ? l$shopPayWalletContent
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$CartWalletPaymentMethodInput<TRes> {
  factory CopyWith$Input$CartWalletPaymentMethodInput(
    Input$CartWalletPaymentMethodInput instance,
    TRes Function(Input$CartWalletPaymentMethodInput) then,
  ) = _CopyWithImpl$Input$CartWalletPaymentMethodInput;

  factory CopyWith$Input$CartWalletPaymentMethodInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CartWalletPaymentMethodInput;

  TRes call({
    Input$ApplePayWalletContentInput? applePayWalletContent,
    Input$ShopPayWalletContentInput? shopPayWalletContent,
  });
  CopyWith$Input$ApplePayWalletContentInput<TRes> get applePayWalletContent;
  CopyWith$Input$ShopPayWalletContentInput<TRes> get shopPayWalletContent;
}

class _CopyWithImpl$Input$CartWalletPaymentMethodInput<TRes>
    implements CopyWith$Input$CartWalletPaymentMethodInput<TRes> {
  _CopyWithImpl$Input$CartWalletPaymentMethodInput(
    this._instance,
    this._then,
  );

  final Input$CartWalletPaymentMethodInput _instance;

  final TRes Function(Input$CartWalletPaymentMethodInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? applePayWalletContent = _undefined,
    Object? shopPayWalletContent = _undefined,
  }) =>
      _then(Input$CartWalletPaymentMethodInput._({
        ..._instance._$data,
        if (applePayWalletContent != _undefined)
          'applePayWalletContent':
              (applePayWalletContent as Input$ApplePayWalletContentInput?),
        if (shopPayWalletContent != _undefined)
          'shopPayWalletContent':
              (shopPayWalletContent as Input$ShopPayWalletContentInput?),
      }));

  CopyWith$Input$ApplePayWalletContentInput<TRes> get applePayWalletContent {
    final local$applePayWalletContent = _instance.applePayWalletContent;
    return local$applePayWalletContent == null
        ? CopyWith$Input$ApplePayWalletContentInput.stub(_then(_instance))
        : CopyWith$Input$ApplePayWalletContentInput(
            local$applePayWalletContent, (e) => call(applePayWalletContent: e));
  }

  CopyWith$Input$ShopPayWalletContentInput<TRes> get shopPayWalletContent {
    final local$shopPayWalletContent = _instance.shopPayWalletContent;
    return local$shopPayWalletContent == null
        ? CopyWith$Input$ShopPayWalletContentInput.stub(_then(_instance))
        : CopyWith$Input$ShopPayWalletContentInput(
            local$shopPayWalletContent, (e) => call(shopPayWalletContent: e));
  }
}

class _CopyWithStubImpl$Input$CartWalletPaymentMethodInput<TRes>
    implements CopyWith$Input$CartWalletPaymentMethodInput<TRes> {
  _CopyWithStubImpl$Input$CartWalletPaymentMethodInput(this._res);

  TRes _res;

  call({
    Input$ApplePayWalletContentInput? applePayWalletContent,
    Input$ShopPayWalletContentInput? shopPayWalletContent,
  }) =>
      _res;

  CopyWith$Input$ApplePayWalletContentInput<TRes> get applePayWalletContent =>
      CopyWith$Input$ApplePayWalletContentInput.stub(_res);

  CopyWith$Input$ShopPayWalletContentInput<TRes> get shopPayWalletContent =>
      CopyWith$Input$ShopPayWalletContentInput.stub(_res);
}

class Input$CheckoutAttributesUpdateV2Input {
  factory Input$CheckoutAttributesUpdateV2Input({
    String? note,
    List<Input$AttributeInput>? customAttributes,
    bool? allowPartialAddresses,
  }) =>
      Input$CheckoutAttributesUpdateV2Input._({
        if (note != null) r'note': note,
        if (customAttributes != null) r'customAttributes': customAttributes,
        if (allowPartialAddresses != null)
          r'allowPartialAddresses': allowPartialAddresses,
      });

  Input$CheckoutAttributesUpdateV2Input._(this._$data);

  factory Input$CheckoutAttributesUpdateV2Input.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('note')) {
      final l$note = data['note'];
      result$data['note'] = (l$note as String?);
    }
    if (data.containsKey('customAttributes')) {
      final l$customAttributes = data['customAttributes'];
      result$data['customAttributes'] = (l$customAttributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('allowPartialAddresses')) {
      final l$allowPartialAddresses = data['allowPartialAddresses'];
      result$data['allowPartialAddresses'] = (l$allowPartialAddresses as bool?);
    }
    return Input$CheckoutAttributesUpdateV2Input._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get note => (_$data['note'] as String?);

  List<Input$AttributeInput>? get customAttributes =>
      (_$data['customAttributes'] as List<Input$AttributeInput>?);

  bool? get allowPartialAddresses => (_$data['allowPartialAddresses'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('note')) {
      final l$note = note;
      result$data['note'] = l$note;
    }
    if (_$data.containsKey('customAttributes')) {
      final l$customAttributes = customAttributes;
      result$data['customAttributes'] =
          l$customAttributes?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('allowPartialAddresses')) {
      final l$allowPartialAddresses = allowPartialAddresses;
      result$data['allowPartialAddresses'] = l$allowPartialAddresses;
    }
    return result$data;
  }

  CopyWith$Input$CheckoutAttributesUpdateV2Input<
          Input$CheckoutAttributesUpdateV2Input>
      get copyWith => CopyWith$Input$CheckoutAttributesUpdateV2Input(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CheckoutAttributesUpdateV2Input) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$note = note;
    final lOther$note = other.note;
    if (_$data.containsKey('note') != other._$data.containsKey('note')) {
      return false;
    }
    if (l$note != lOther$note) {
      return false;
    }
    final l$customAttributes = customAttributes;
    final lOther$customAttributes = other.customAttributes;
    if (_$data.containsKey('customAttributes') !=
        other._$data.containsKey('customAttributes')) {
      return false;
    }
    if (l$customAttributes != null && lOther$customAttributes != null) {
      if (l$customAttributes.length != lOther$customAttributes.length) {
        return false;
      }
      for (int i = 0; i < l$customAttributes.length; i++) {
        final l$customAttributes$entry = l$customAttributes[i];
        final lOther$customAttributes$entry = lOther$customAttributes[i];
        if (l$customAttributes$entry != lOther$customAttributes$entry) {
          return false;
        }
      }
    } else if (l$customAttributes != lOther$customAttributes) {
      return false;
    }
    final l$allowPartialAddresses = allowPartialAddresses;
    final lOther$allowPartialAddresses = other.allowPartialAddresses;
    if (_$data.containsKey('allowPartialAddresses') !=
        other._$data.containsKey('allowPartialAddresses')) {
      return false;
    }
    if (l$allowPartialAddresses != lOther$allowPartialAddresses) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$note = note;
    final l$customAttributes = customAttributes;
    final l$allowPartialAddresses = allowPartialAddresses;
    return Object.hashAll([
      _$data.containsKey('note') ? l$note : const {},
      _$data.containsKey('customAttributes')
          ? l$customAttributes == null
              ? null
              : Object.hashAll(l$customAttributes.map((v) => v))
          : const {},
      _$data.containsKey('allowPartialAddresses')
          ? l$allowPartialAddresses
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$CheckoutAttributesUpdateV2Input<TRes> {
  factory CopyWith$Input$CheckoutAttributesUpdateV2Input(
    Input$CheckoutAttributesUpdateV2Input instance,
    TRes Function(Input$CheckoutAttributesUpdateV2Input) then,
  ) = _CopyWithImpl$Input$CheckoutAttributesUpdateV2Input;

  factory CopyWith$Input$CheckoutAttributesUpdateV2Input.stub(TRes res) =
      _CopyWithStubImpl$Input$CheckoutAttributesUpdateV2Input;

  TRes call({
    String? note,
    List<Input$AttributeInput>? customAttributes,
    bool? allowPartialAddresses,
  });
  TRes customAttributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CheckoutAttributesUpdateV2Input<TRes>
    implements CopyWith$Input$CheckoutAttributesUpdateV2Input<TRes> {
  _CopyWithImpl$Input$CheckoutAttributesUpdateV2Input(
    this._instance,
    this._then,
  );

  final Input$CheckoutAttributesUpdateV2Input _instance;

  final TRes Function(Input$CheckoutAttributesUpdateV2Input) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? note = _undefined,
    Object? customAttributes = _undefined,
    Object? allowPartialAddresses = _undefined,
  }) =>
      _then(Input$CheckoutAttributesUpdateV2Input._({
        ..._instance._$data,
        if (note != _undefined) 'note': (note as String?),
        if (customAttributes != _undefined)
          'customAttributes': (customAttributes as List<Input$AttributeInput>?),
        if (allowPartialAddresses != _undefined)
          'allowPartialAddresses': (allowPartialAddresses as bool?),
      }));

  TRes customAttributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          customAttributes: _fn(_instance.customAttributes
              ?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CheckoutAttributesUpdateV2Input<TRes>
    implements CopyWith$Input$CheckoutAttributesUpdateV2Input<TRes> {
  _CopyWithStubImpl$Input$CheckoutAttributesUpdateV2Input(this._res);

  TRes _res;

  call({
    String? note,
    List<Input$AttributeInput>? customAttributes,
    bool? allowPartialAddresses,
  }) =>
      _res;

  customAttributes(_fn) => _res;
}

class Input$CheckoutBuyerIdentityInput {
  factory Input$CheckoutBuyerIdentityInput(
          {required Enum$CountryCode countryCode}) =>
      Input$CheckoutBuyerIdentityInput._({
        r'countryCode': countryCode,
      });

  Input$CheckoutBuyerIdentityInput._(this._$data);

  factory Input$CheckoutBuyerIdentityInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$countryCode = data['countryCode'];
    result$data['countryCode'] =
        fromJson$Enum$CountryCode((l$countryCode as String));
    return Input$CheckoutBuyerIdentityInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$CountryCode get countryCode =>
      (_$data['countryCode'] as Enum$CountryCode);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$countryCode = countryCode;
    result$data['countryCode'] = toJson$Enum$CountryCode(l$countryCode);
    return result$data;
  }

  CopyWith$Input$CheckoutBuyerIdentityInput<Input$CheckoutBuyerIdentityInput>
      get copyWith => CopyWith$Input$CheckoutBuyerIdentityInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CheckoutBuyerIdentityInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$countryCode = countryCode;
    final lOther$countryCode = other.countryCode;
    if (l$countryCode != lOther$countryCode) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$countryCode = countryCode;
    return Object.hashAll([l$countryCode]);
  }
}

abstract class CopyWith$Input$CheckoutBuyerIdentityInput<TRes> {
  factory CopyWith$Input$CheckoutBuyerIdentityInput(
    Input$CheckoutBuyerIdentityInput instance,
    TRes Function(Input$CheckoutBuyerIdentityInput) then,
  ) = _CopyWithImpl$Input$CheckoutBuyerIdentityInput;

  factory CopyWith$Input$CheckoutBuyerIdentityInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CheckoutBuyerIdentityInput;

  TRes call({Enum$CountryCode? countryCode});
}

class _CopyWithImpl$Input$CheckoutBuyerIdentityInput<TRes>
    implements CopyWith$Input$CheckoutBuyerIdentityInput<TRes> {
  _CopyWithImpl$Input$CheckoutBuyerIdentityInput(
    this._instance,
    this._then,
  );

  final Input$CheckoutBuyerIdentityInput _instance;

  final TRes Function(Input$CheckoutBuyerIdentityInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? countryCode = _undefined}) =>
      _then(Input$CheckoutBuyerIdentityInput._({
        ..._instance._$data,
        if (countryCode != _undefined && countryCode != null)
          'countryCode': (countryCode as Enum$CountryCode),
      }));
}

class _CopyWithStubImpl$Input$CheckoutBuyerIdentityInput<TRes>
    implements CopyWith$Input$CheckoutBuyerIdentityInput<TRes> {
  _CopyWithStubImpl$Input$CheckoutBuyerIdentityInput(this._res);

  TRes _res;

  call({Enum$CountryCode? countryCode}) => _res;
}

class Input$CheckoutCreateInput {
  factory Input$CheckoutCreateInput({
    String? email,
    List<Input$CheckoutLineItemInput>? lineItems,
    Input$MailingAddressInput? shippingAddress,
    String? note,
    List<Input$AttributeInput>? customAttributes,
    bool? allowPartialAddresses,
    Input$CheckoutBuyerIdentityInput? buyerIdentity,
  }) =>
      Input$CheckoutCreateInput._({
        if (email != null) r'email': email,
        if (lineItems != null) r'lineItems': lineItems,
        if (shippingAddress != null) r'shippingAddress': shippingAddress,
        if (note != null) r'note': note,
        if (customAttributes != null) r'customAttributes': customAttributes,
        if (allowPartialAddresses != null)
          r'allowPartialAddresses': allowPartialAddresses,
        if (buyerIdentity != null) r'buyerIdentity': buyerIdentity,
      });

  Input$CheckoutCreateInput._(this._$data);

  factory Input$CheckoutCreateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('lineItems')) {
      final l$lineItems = data['lineItems'];
      result$data['lineItems'] = (l$lineItems as List<dynamic>?)
          ?.map((e) =>
              Input$CheckoutLineItemInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('shippingAddress')) {
      final l$shippingAddress = data['shippingAddress'];
      result$data['shippingAddress'] = l$shippingAddress == null
          ? null
          : Input$MailingAddressInput.fromJson(
              (l$shippingAddress as Map<String, dynamic>));
    }
    if (data.containsKey('note')) {
      final l$note = data['note'];
      result$data['note'] = (l$note as String?);
    }
    if (data.containsKey('customAttributes')) {
      final l$customAttributes = data['customAttributes'];
      result$data['customAttributes'] = (l$customAttributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('allowPartialAddresses')) {
      final l$allowPartialAddresses = data['allowPartialAddresses'];
      result$data['allowPartialAddresses'] = (l$allowPartialAddresses as bool?);
    }
    if (data.containsKey('buyerIdentity')) {
      final l$buyerIdentity = data['buyerIdentity'];
      result$data['buyerIdentity'] = l$buyerIdentity == null
          ? null
          : Input$CheckoutBuyerIdentityInput.fromJson(
              (l$buyerIdentity as Map<String, dynamic>));
    }
    return Input$CheckoutCreateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get email => (_$data['email'] as String?);

  List<Input$CheckoutLineItemInput>? get lineItems =>
      (_$data['lineItems'] as List<Input$CheckoutLineItemInput>?);

  Input$MailingAddressInput? get shippingAddress =>
      (_$data['shippingAddress'] as Input$MailingAddressInput?);

  String? get note => (_$data['note'] as String?);

  List<Input$AttributeInput>? get customAttributes =>
      (_$data['customAttributes'] as List<Input$AttributeInput>?);

  bool? get allowPartialAddresses => (_$data['allowPartialAddresses'] as bool?);

  Input$CheckoutBuyerIdentityInput? get buyerIdentity =>
      (_$data['buyerIdentity'] as Input$CheckoutBuyerIdentityInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('lineItems')) {
      final l$lineItems = lineItems;
      result$data['lineItems'] = l$lineItems?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('shippingAddress')) {
      final l$shippingAddress = shippingAddress;
      result$data['shippingAddress'] = l$shippingAddress?.toJson();
    }
    if (_$data.containsKey('note')) {
      final l$note = note;
      result$data['note'] = l$note;
    }
    if (_$data.containsKey('customAttributes')) {
      final l$customAttributes = customAttributes;
      result$data['customAttributes'] =
          l$customAttributes?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('allowPartialAddresses')) {
      final l$allowPartialAddresses = allowPartialAddresses;
      result$data['allowPartialAddresses'] = l$allowPartialAddresses;
    }
    if (_$data.containsKey('buyerIdentity')) {
      final l$buyerIdentity = buyerIdentity;
      result$data['buyerIdentity'] = l$buyerIdentity?.toJson();
    }
    return result$data;
  }

  CopyWith$Input$CheckoutCreateInput<Input$CheckoutCreateInput> get copyWith =>
      CopyWith$Input$CheckoutCreateInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CheckoutCreateInput) ||
        runtimeType != other.runtimeType) {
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
    final l$lineItems = lineItems;
    final lOther$lineItems = other.lineItems;
    if (_$data.containsKey('lineItems') !=
        other._$data.containsKey('lineItems')) {
      return false;
    }
    if (l$lineItems != null && lOther$lineItems != null) {
      if (l$lineItems.length != lOther$lineItems.length) {
        return false;
      }
      for (int i = 0; i < l$lineItems.length; i++) {
        final l$lineItems$entry = l$lineItems[i];
        final lOther$lineItems$entry = lOther$lineItems[i];
        if (l$lineItems$entry != lOther$lineItems$entry) {
          return false;
        }
      }
    } else if (l$lineItems != lOther$lineItems) {
      return false;
    }
    final l$shippingAddress = shippingAddress;
    final lOther$shippingAddress = other.shippingAddress;
    if (_$data.containsKey('shippingAddress') !=
        other._$data.containsKey('shippingAddress')) {
      return false;
    }
    if (l$shippingAddress != lOther$shippingAddress) {
      return false;
    }
    final l$note = note;
    final lOther$note = other.note;
    if (_$data.containsKey('note') != other._$data.containsKey('note')) {
      return false;
    }
    if (l$note != lOther$note) {
      return false;
    }
    final l$customAttributes = customAttributes;
    final lOther$customAttributes = other.customAttributes;
    if (_$data.containsKey('customAttributes') !=
        other._$data.containsKey('customAttributes')) {
      return false;
    }
    if (l$customAttributes != null && lOther$customAttributes != null) {
      if (l$customAttributes.length != lOther$customAttributes.length) {
        return false;
      }
      for (int i = 0; i < l$customAttributes.length; i++) {
        final l$customAttributes$entry = l$customAttributes[i];
        final lOther$customAttributes$entry = lOther$customAttributes[i];
        if (l$customAttributes$entry != lOther$customAttributes$entry) {
          return false;
        }
      }
    } else if (l$customAttributes != lOther$customAttributes) {
      return false;
    }
    final l$allowPartialAddresses = allowPartialAddresses;
    final lOther$allowPartialAddresses = other.allowPartialAddresses;
    if (_$data.containsKey('allowPartialAddresses') !=
        other._$data.containsKey('allowPartialAddresses')) {
      return false;
    }
    if (l$allowPartialAddresses != lOther$allowPartialAddresses) {
      return false;
    }
    final l$buyerIdentity = buyerIdentity;
    final lOther$buyerIdentity = other.buyerIdentity;
    if (_$data.containsKey('buyerIdentity') !=
        other._$data.containsKey('buyerIdentity')) {
      return false;
    }
    if (l$buyerIdentity != lOther$buyerIdentity) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$lineItems = lineItems;
    final l$shippingAddress = shippingAddress;
    final l$note = note;
    final l$customAttributes = customAttributes;
    final l$allowPartialAddresses = allowPartialAddresses;
    final l$buyerIdentity = buyerIdentity;
    return Object.hashAll([
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('lineItems')
          ? l$lineItems == null
              ? null
              : Object.hashAll(l$lineItems.map((v) => v))
          : const {},
      _$data.containsKey('shippingAddress') ? l$shippingAddress : const {},
      _$data.containsKey('note') ? l$note : const {},
      _$data.containsKey('customAttributes')
          ? l$customAttributes == null
              ? null
              : Object.hashAll(l$customAttributes.map((v) => v))
          : const {},
      _$data.containsKey('allowPartialAddresses')
          ? l$allowPartialAddresses
          : const {},
      _$data.containsKey('buyerIdentity') ? l$buyerIdentity : const {},
    ]);
  }
}

abstract class CopyWith$Input$CheckoutCreateInput<TRes> {
  factory CopyWith$Input$CheckoutCreateInput(
    Input$CheckoutCreateInput instance,
    TRes Function(Input$CheckoutCreateInput) then,
  ) = _CopyWithImpl$Input$CheckoutCreateInput;

  factory CopyWith$Input$CheckoutCreateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CheckoutCreateInput;

  TRes call({
    String? email,
    List<Input$CheckoutLineItemInput>? lineItems,
    Input$MailingAddressInput? shippingAddress,
    String? note,
    List<Input$AttributeInput>? customAttributes,
    bool? allowPartialAddresses,
    Input$CheckoutBuyerIdentityInput? buyerIdentity,
  });
  TRes lineItems(
      Iterable<Input$CheckoutLineItemInput>? Function(
              Iterable<
                  CopyWith$Input$CheckoutLineItemInput<
                      Input$CheckoutLineItemInput>>?)
          _fn);
  CopyWith$Input$MailingAddressInput<TRes> get shippingAddress;
  TRes customAttributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
  CopyWith$Input$CheckoutBuyerIdentityInput<TRes> get buyerIdentity;
}

class _CopyWithImpl$Input$CheckoutCreateInput<TRes>
    implements CopyWith$Input$CheckoutCreateInput<TRes> {
  _CopyWithImpl$Input$CheckoutCreateInput(
    this._instance,
    this._then,
  );

  final Input$CheckoutCreateInput _instance;

  final TRes Function(Input$CheckoutCreateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? lineItems = _undefined,
    Object? shippingAddress = _undefined,
    Object? note = _undefined,
    Object? customAttributes = _undefined,
    Object? allowPartialAddresses = _undefined,
    Object? buyerIdentity = _undefined,
  }) =>
      _then(Input$CheckoutCreateInput._({
        ..._instance._$data,
        if (email != _undefined) 'email': (email as String?),
        if (lineItems != _undefined)
          'lineItems': (lineItems as List<Input$CheckoutLineItemInput>?),
        if (shippingAddress != _undefined)
          'shippingAddress': (shippingAddress as Input$MailingAddressInput?),
        if (note != _undefined) 'note': (note as String?),
        if (customAttributes != _undefined)
          'customAttributes': (customAttributes as List<Input$AttributeInput>?),
        if (allowPartialAddresses != _undefined)
          'allowPartialAddresses': (allowPartialAddresses as bool?),
        if (buyerIdentity != _undefined)
          'buyerIdentity': (buyerIdentity as Input$CheckoutBuyerIdentityInput?),
      }));

  TRes lineItems(
          Iterable<Input$CheckoutLineItemInput>? Function(
                  Iterable<
                      CopyWith$Input$CheckoutLineItemInput<
                          Input$CheckoutLineItemInput>>?)
              _fn) =>
      call(
          lineItems: _fn(_instance.lineItems
              ?.map((e) => CopyWith$Input$CheckoutLineItemInput(
                    e,
                    (i) => i,
                  )))?.toList());

  CopyWith$Input$MailingAddressInput<TRes> get shippingAddress {
    final local$shippingAddress = _instance.shippingAddress;
    return local$shippingAddress == null
        ? CopyWith$Input$MailingAddressInput.stub(_then(_instance))
        : CopyWith$Input$MailingAddressInput(
            local$shippingAddress, (e) => call(shippingAddress: e));
  }

  TRes customAttributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          customAttributes: _fn(_instance.customAttributes
              ?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());

  CopyWith$Input$CheckoutBuyerIdentityInput<TRes> get buyerIdentity {
    final local$buyerIdentity = _instance.buyerIdentity;
    return local$buyerIdentity == null
        ? CopyWith$Input$CheckoutBuyerIdentityInput.stub(_then(_instance))
        : CopyWith$Input$CheckoutBuyerIdentityInput(
            local$buyerIdentity, (e) => call(buyerIdentity: e));
  }
}

class _CopyWithStubImpl$Input$CheckoutCreateInput<TRes>
    implements CopyWith$Input$CheckoutCreateInput<TRes> {
  _CopyWithStubImpl$Input$CheckoutCreateInput(this._res);

  TRes _res;

  call({
    String? email,
    List<Input$CheckoutLineItemInput>? lineItems,
    Input$MailingAddressInput? shippingAddress,
    String? note,
    List<Input$AttributeInput>? customAttributes,
    bool? allowPartialAddresses,
    Input$CheckoutBuyerIdentityInput? buyerIdentity,
  }) =>
      _res;

  lineItems(_fn) => _res;

  CopyWith$Input$MailingAddressInput<TRes> get shippingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);

  customAttributes(_fn) => _res;

  CopyWith$Input$CheckoutBuyerIdentityInput<TRes> get buyerIdentity =>
      CopyWith$Input$CheckoutBuyerIdentityInput.stub(_res);
}

class Input$CheckoutLineItemInput {
  factory Input$CheckoutLineItemInput({
    List<Input$AttributeInput>? customAttributes,
    required int quantity,
    required String variantId,
  }) =>
      Input$CheckoutLineItemInput._({
        if (customAttributes != null) r'customAttributes': customAttributes,
        r'quantity': quantity,
        r'variantId': variantId,
      });

  Input$CheckoutLineItemInput._(this._$data);

  factory Input$CheckoutLineItemInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('customAttributes')) {
      final l$customAttributes = data['customAttributes'];
      result$data['customAttributes'] = (l$customAttributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    final l$quantity = data['quantity'];
    result$data['quantity'] = (l$quantity as int);
    final l$variantId = data['variantId'];
    result$data['variantId'] = (l$variantId as String);
    return Input$CheckoutLineItemInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$AttributeInput>? get customAttributes =>
      (_$data['customAttributes'] as List<Input$AttributeInput>?);

  int get quantity => (_$data['quantity'] as int);

  String get variantId => (_$data['variantId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('customAttributes')) {
      final l$customAttributes = customAttributes;
      result$data['customAttributes'] =
          l$customAttributes?.map((e) => e.toJson()).toList();
    }
    final l$quantity = quantity;
    result$data['quantity'] = l$quantity;
    final l$variantId = variantId;
    result$data['variantId'] = l$variantId;
    return result$data;
  }

  CopyWith$Input$CheckoutLineItemInput<Input$CheckoutLineItemInput>
      get copyWith => CopyWith$Input$CheckoutLineItemInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CheckoutLineItemInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$customAttributes = customAttributes;
    final lOther$customAttributes = other.customAttributes;
    if (_$data.containsKey('customAttributes') !=
        other._$data.containsKey('customAttributes')) {
      return false;
    }
    if (l$customAttributes != null && lOther$customAttributes != null) {
      if (l$customAttributes.length != lOther$customAttributes.length) {
        return false;
      }
      for (int i = 0; i < l$customAttributes.length; i++) {
        final l$customAttributes$entry = l$customAttributes[i];
        final lOther$customAttributes$entry = lOther$customAttributes[i];
        if (l$customAttributes$entry != lOther$customAttributes$entry) {
          return false;
        }
      }
    } else if (l$customAttributes != lOther$customAttributes) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$variantId = variantId;
    final lOther$variantId = other.variantId;
    if (l$variantId != lOther$variantId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$customAttributes = customAttributes;
    final l$quantity = quantity;
    final l$variantId = variantId;
    return Object.hashAll([
      _$data.containsKey('customAttributes')
          ? l$customAttributes == null
              ? null
              : Object.hashAll(l$customAttributes.map((v) => v))
          : const {},
      l$quantity,
      l$variantId,
    ]);
  }
}

abstract class CopyWith$Input$CheckoutLineItemInput<TRes> {
  factory CopyWith$Input$CheckoutLineItemInput(
    Input$CheckoutLineItemInput instance,
    TRes Function(Input$CheckoutLineItemInput) then,
  ) = _CopyWithImpl$Input$CheckoutLineItemInput;

  factory CopyWith$Input$CheckoutLineItemInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CheckoutLineItemInput;

  TRes call({
    List<Input$AttributeInput>? customAttributes,
    int? quantity,
    String? variantId,
  });
  TRes customAttributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CheckoutLineItemInput<TRes>
    implements CopyWith$Input$CheckoutLineItemInput<TRes> {
  _CopyWithImpl$Input$CheckoutLineItemInput(
    this._instance,
    this._then,
  );

  final Input$CheckoutLineItemInput _instance;

  final TRes Function(Input$CheckoutLineItemInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? customAttributes = _undefined,
    Object? quantity = _undefined,
    Object? variantId = _undefined,
  }) =>
      _then(Input$CheckoutLineItemInput._({
        ..._instance._$data,
        if (customAttributes != _undefined)
          'customAttributes': (customAttributes as List<Input$AttributeInput>?),
        if (quantity != _undefined && quantity != null)
          'quantity': (quantity as int),
        if (variantId != _undefined && variantId != null)
          'variantId': (variantId as String),
      }));

  TRes customAttributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          customAttributes: _fn(_instance.customAttributes
              ?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CheckoutLineItemInput<TRes>
    implements CopyWith$Input$CheckoutLineItemInput<TRes> {
  _CopyWithStubImpl$Input$CheckoutLineItemInput(this._res);

  TRes _res;

  call({
    List<Input$AttributeInput>? customAttributes,
    int? quantity,
    String? variantId,
  }) =>
      _res;

  customAttributes(_fn) => _res;
}

class Input$CheckoutLineItemUpdateInput {
  factory Input$CheckoutLineItemUpdateInput({
    String? id,
    String? variantId,
    int? quantity,
    List<Input$AttributeInput>? customAttributes,
  }) =>
      Input$CheckoutLineItemUpdateInput._({
        if (id != null) r'id': id,
        if (variantId != null) r'variantId': variantId,
        if (quantity != null) r'quantity': quantity,
        if (customAttributes != null) r'customAttributes': customAttributes,
      });

  Input$CheckoutLineItemUpdateInput._(this._$data);

  factory Input$CheckoutLineItemUpdateInput.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('id')) {
      final l$id = data['id'];
      result$data['id'] = (l$id as String?);
    }
    if (data.containsKey('variantId')) {
      final l$variantId = data['variantId'];
      result$data['variantId'] = (l$variantId as String?);
    }
    if (data.containsKey('quantity')) {
      final l$quantity = data['quantity'];
      result$data['quantity'] = (l$quantity as int?);
    }
    if (data.containsKey('customAttributes')) {
      final l$customAttributes = data['customAttributes'];
      result$data['customAttributes'] = (l$customAttributes as List<dynamic>?)
          ?.map(
              (e) => Input$AttributeInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    return Input$CheckoutLineItemUpdateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get id => (_$data['id'] as String?);

  String? get variantId => (_$data['variantId'] as String?);

  int? get quantity => (_$data['quantity'] as int?);

  List<Input$AttributeInput>? get customAttributes =>
      (_$data['customAttributes'] as List<Input$AttributeInput>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('id')) {
      final l$id = id;
      result$data['id'] = l$id;
    }
    if (_$data.containsKey('variantId')) {
      final l$variantId = variantId;
      result$data['variantId'] = l$variantId;
    }
    if (_$data.containsKey('quantity')) {
      final l$quantity = quantity;
      result$data['quantity'] = l$quantity;
    }
    if (_$data.containsKey('customAttributes')) {
      final l$customAttributes = customAttributes;
      result$data['customAttributes'] =
          l$customAttributes?.map((e) => e.toJson()).toList();
    }
    return result$data;
  }

  CopyWith$Input$CheckoutLineItemUpdateInput<Input$CheckoutLineItemUpdateInput>
      get copyWith => CopyWith$Input$CheckoutLineItemUpdateInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CheckoutLineItemUpdateInput) ||
        runtimeType != other.runtimeType) {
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
    final l$variantId = variantId;
    final lOther$variantId = other.variantId;
    if (_$data.containsKey('variantId') !=
        other._$data.containsKey('variantId')) {
      return false;
    }
    if (l$variantId != lOther$variantId) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (_$data.containsKey('quantity') !=
        other._$data.containsKey('quantity')) {
      return false;
    }
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$customAttributes = customAttributes;
    final lOther$customAttributes = other.customAttributes;
    if (_$data.containsKey('customAttributes') !=
        other._$data.containsKey('customAttributes')) {
      return false;
    }
    if (l$customAttributes != null && lOther$customAttributes != null) {
      if (l$customAttributes.length != lOther$customAttributes.length) {
        return false;
      }
      for (int i = 0; i < l$customAttributes.length; i++) {
        final l$customAttributes$entry = l$customAttributes[i];
        final lOther$customAttributes$entry = lOther$customAttributes[i];
        if (l$customAttributes$entry != lOther$customAttributes$entry) {
          return false;
        }
      }
    } else if (l$customAttributes != lOther$customAttributes) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$variantId = variantId;
    final l$quantity = quantity;
    final l$customAttributes = customAttributes;
    return Object.hashAll([
      _$data.containsKey('id') ? l$id : const {},
      _$data.containsKey('variantId') ? l$variantId : const {},
      _$data.containsKey('quantity') ? l$quantity : const {},
      _$data.containsKey('customAttributes')
          ? l$customAttributes == null
              ? null
              : Object.hashAll(l$customAttributes.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$CheckoutLineItemUpdateInput<TRes> {
  factory CopyWith$Input$CheckoutLineItemUpdateInput(
    Input$CheckoutLineItemUpdateInput instance,
    TRes Function(Input$CheckoutLineItemUpdateInput) then,
  ) = _CopyWithImpl$Input$CheckoutLineItemUpdateInput;

  factory CopyWith$Input$CheckoutLineItemUpdateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CheckoutLineItemUpdateInput;

  TRes call({
    String? id,
    String? variantId,
    int? quantity,
    List<Input$AttributeInput>? customAttributes,
  });
  TRes customAttributes(
      Iterable<Input$AttributeInput>? Function(
              Iterable<CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
          _fn);
}

class _CopyWithImpl$Input$CheckoutLineItemUpdateInput<TRes>
    implements CopyWith$Input$CheckoutLineItemUpdateInput<TRes> {
  _CopyWithImpl$Input$CheckoutLineItemUpdateInput(
    this._instance,
    this._then,
  );

  final Input$CheckoutLineItemUpdateInput _instance;

  final TRes Function(Input$CheckoutLineItemUpdateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? variantId = _undefined,
    Object? quantity = _undefined,
    Object? customAttributes = _undefined,
  }) =>
      _then(Input$CheckoutLineItemUpdateInput._({
        ..._instance._$data,
        if (id != _undefined) 'id': (id as String?),
        if (variantId != _undefined) 'variantId': (variantId as String?),
        if (quantity != _undefined) 'quantity': (quantity as int?),
        if (customAttributes != _undefined)
          'customAttributes': (customAttributes as List<Input$AttributeInput>?),
      }));

  TRes customAttributes(
          Iterable<Input$AttributeInput>? Function(
                  Iterable<
                      CopyWith$Input$AttributeInput<Input$AttributeInput>>?)
              _fn) =>
      call(
          customAttributes: _fn(_instance.customAttributes
              ?.map((e) => CopyWith$Input$AttributeInput(
                    e,
                    (i) => i,
                  )))?.toList());
}

class _CopyWithStubImpl$Input$CheckoutLineItemUpdateInput<TRes>
    implements CopyWith$Input$CheckoutLineItemUpdateInput<TRes> {
  _CopyWithStubImpl$Input$CheckoutLineItemUpdateInput(this._res);

  TRes _res;

  call({
    String? id,
    String? variantId,
    int? quantity,
    List<Input$AttributeInput>? customAttributes,
  }) =>
      _res;

  customAttributes(_fn) => _res;
}

class Input$CreditCardPaymentInputV2 {
  factory Input$CreditCardPaymentInputV2({
    required Input$MoneyInput paymentAmount,
    required String idempotencyKey,
    required Input$MailingAddressInput billingAddress,
    required String vaultId,
    bool? test,
  }) =>
      Input$CreditCardPaymentInputV2._({
        r'paymentAmount': paymentAmount,
        r'idempotencyKey': idempotencyKey,
        r'billingAddress': billingAddress,
        r'vaultId': vaultId,
        if (test != null) r'test': test,
      });

  Input$CreditCardPaymentInputV2._(this._$data);

  factory Input$CreditCardPaymentInputV2.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$paymentAmount = data['paymentAmount'];
    result$data['paymentAmount'] =
        Input$MoneyInput.fromJson((l$paymentAmount as Map<String, dynamic>));
    final l$idempotencyKey = data['idempotencyKey'];
    result$data['idempotencyKey'] = (l$idempotencyKey as String);
    final l$billingAddress = data['billingAddress'];
    result$data['billingAddress'] = Input$MailingAddressInput.fromJson(
        (l$billingAddress as Map<String, dynamic>));
    final l$vaultId = data['vaultId'];
    result$data['vaultId'] = (l$vaultId as String);
    if (data.containsKey('test')) {
      final l$test = data['test'];
      result$data['test'] = (l$test as bool?);
    }
    return Input$CreditCardPaymentInputV2._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MoneyInput get paymentAmount =>
      (_$data['paymentAmount'] as Input$MoneyInput);

  String get idempotencyKey => (_$data['idempotencyKey'] as String);

  Input$MailingAddressInput get billingAddress =>
      (_$data['billingAddress'] as Input$MailingAddressInput);

  String get vaultId => (_$data['vaultId'] as String);

  bool? get test => (_$data['test'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$paymentAmount = paymentAmount;
    result$data['paymentAmount'] = l$paymentAmount.toJson();
    final l$idempotencyKey = idempotencyKey;
    result$data['idempotencyKey'] = l$idempotencyKey;
    final l$billingAddress = billingAddress;
    result$data['billingAddress'] = l$billingAddress.toJson();
    final l$vaultId = vaultId;
    result$data['vaultId'] = l$vaultId;
    if (_$data.containsKey('test')) {
      final l$test = test;
      result$data['test'] = l$test;
    }
    return result$data;
  }

  CopyWith$Input$CreditCardPaymentInputV2<Input$CreditCardPaymentInputV2>
      get copyWith => CopyWith$Input$CreditCardPaymentInputV2(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CreditCardPaymentInputV2) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$paymentAmount = paymentAmount;
    final lOther$paymentAmount = other.paymentAmount;
    if (l$paymentAmount != lOther$paymentAmount) {
      return false;
    }
    final l$idempotencyKey = idempotencyKey;
    final lOther$idempotencyKey = other.idempotencyKey;
    if (l$idempotencyKey != lOther$idempotencyKey) {
      return false;
    }
    final l$billingAddress = billingAddress;
    final lOther$billingAddress = other.billingAddress;
    if (l$billingAddress != lOther$billingAddress) {
      return false;
    }
    final l$vaultId = vaultId;
    final lOther$vaultId = other.vaultId;
    if (l$vaultId != lOther$vaultId) {
      return false;
    }
    final l$test = test;
    final lOther$test = other.test;
    if (_$data.containsKey('test') != other._$data.containsKey('test')) {
      return false;
    }
    if (l$test != lOther$test) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$paymentAmount = paymentAmount;
    final l$idempotencyKey = idempotencyKey;
    final l$billingAddress = billingAddress;
    final l$vaultId = vaultId;
    final l$test = test;
    return Object.hashAll([
      l$paymentAmount,
      l$idempotencyKey,
      l$billingAddress,
      l$vaultId,
      _$data.containsKey('test') ? l$test : const {},
    ]);
  }
}

abstract class CopyWith$Input$CreditCardPaymentInputV2<TRes> {
  factory CopyWith$Input$CreditCardPaymentInputV2(
    Input$CreditCardPaymentInputV2 instance,
    TRes Function(Input$CreditCardPaymentInputV2) then,
  ) = _CopyWithImpl$Input$CreditCardPaymentInputV2;

  factory CopyWith$Input$CreditCardPaymentInputV2.stub(TRes res) =
      _CopyWithStubImpl$Input$CreditCardPaymentInputV2;

  TRes call({
    Input$MoneyInput? paymentAmount,
    String? idempotencyKey,
    Input$MailingAddressInput? billingAddress,
    String? vaultId,
    bool? test,
  });
  CopyWith$Input$MoneyInput<TRes> get paymentAmount;
  CopyWith$Input$MailingAddressInput<TRes> get billingAddress;
}

class _CopyWithImpl$Input$CreditCardPaymentInputV2<TRes>
    implements CopyWith$Input$CreditCardPaymentInputV2<TRes> {
  _CopyWithImpl$Input$CreditCardPaymentInputV2(
    this._instance,
    this._then,
  );

  final Input$CreditCardPaymentInputV2 _instance;

  final TRes Function(Input$CreditCardPaymentInputV2) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? paymentAmount = _undefined,
    Object? idempotencyKey = _undefined,
    Object? billingAddress = _undefined,
    Object? vaultId = _undefined,
    Object? test = _undefined,
  }) =>
      _then(Input$CreditCardPaymentInputV2._({
        ..._instance._$data,
        if (paymentAmount != _undefined && paymentAmount != null)
          'paymentAmount': (paymentAmount as Input$MoneyInput),
        if (idempotencyKey != _undefined && idempotencyKey != null)
          'idempotencyKey': (idempotencyKey as String),
        if (billingAddress != _undefined && billingAddress != null)
          'billingAddress': (billingAddress as Input$MailingAddressInput),
        if (vaultId != _undefined && vaultId != null)
          'vaultId': (vaultId as String),
        if (test != _undefined) 'test': (test as bool?),
      }));

  CopyWith$Input$MoneyInput<TRes> get paymentAmount {
    final local$paymentAmount = _instance.paymentAmount;
    return CopyWith$Input$MoneyInput(
        local$paymentAmount, (e) => call(paymentAmount: e));
  }

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress {
    final local$billingAddress = _instance.billingAddress;
    return CopyWith$Input$MailingAddressInput(
        local$billingAddress, (e) => call(billingAddress: e));
  }
}

class _CopyWithStubImpl$Input$CreditCardPaymentInputV2<TRes>
    implements CopyWith$Input$CreditCardPaymentInputV2<TRes> {
  _CopyWithStubImpl$Input$CreditCardPaymentInputV2(this._res);

  TRes _res;

  call({
    Input$MoneyInput? paymentAmount,
    String? idempotencyKey,
    Input$MailingAddressInput? billingAddress,
    String? vaultId,
    bool? test,
  }) =>
      _res;

  CopyWith$Input$MoneyInput<TRes> get paymentAmount =>
      CopyWith$Input$MoneyInput.stub(_res);

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);
}

class Input$CustomerAccessTokenCreateInput {
  factory Input$CustomerAccessTokenCreateInput({
    required String email,
    required String password,
  }) =>
      Input$CustomerAccessTokenCreateInput._({
        r'email': email,
        r'password': password,
      });

  Input$CustomerAccessTokenCreateInput._(this._$data);

  factory Input$CustomerAccessTokenCreateInput.fromJson(
      Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    return Input$CustomerAccessTokenCreateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get password => (_$data['password'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$password = password;
    result$data['password'] = l$password;
    return result$data;
  }

  CopyWith$Input$CustomerAccessTokenCreateInput<
          Input$CustomerAccessTokenCreateInput>
      get copyWith => CopyWith$Input$CustomerAccessTokenCreateInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CustomerAccessTokenCreateInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$password = password;
    return Object.hashAll([
      l$email,
      l$password,
    ]);
  }
}

abstract class CopyWith$Input$CustomerAccessTokenCreateInput<TRes> {
  factory CopyWith$Input$CustomerAccessTokenCreateInput(
    Input$CustomerAccessTokenCreateInput instance,
    TRes Function(Input$CustomerAccessTokenCreateInput) then,
  ) = _CopyWithImpl$Input$CustomerAccessTokenCreateInput;

  factory CopyWith$Input$CustomerAccessTokenCreateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CustomerAccessTokenCreateInput;

  TRes call({
    String? email,
    String? password,
  });
}

class _CopyWithImpl$Input$CustomerAccessTokenCreateInput<TRes>
    implements CopyWith$Input$CustomerAccessTokenCreateInput<TRes> {
  _CopyWithImpl$Input$CustomerAccessTokenCreateInput(
    this._instance,
    this._then,
  );

  final Input$CustomerAccessTokenCreateInput _instance;

  final TRes Function(Input$CustomerAccessTokenCreateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? password = _undefined,
  }) =>
      _then(Input$CustomerAccessTokenCreateInput._({
        ..._instance._$data,
        if (email != _undefined && email != null) 'email': (email as String),
        if (password != _undefined && password != null)
          'password': (password as String),
      }));
}

class _CopyWithStubImpl$Input$CustomerAccessTokenCreateInput<TRes>
    implements CopyWith$Input$CustomerAccessTokenCreateInput<TRes> {
  _CopyWithStubImpl$Input$CustomerAccessTokenCreateInput(this._res);

  TRes _res;

  call({
    String? email,
    String? password,
  }) =>
      _res;
}

class Input$CustomerActivateInput {
  factory Input$CustomerActivateInput({
    required String activationToken,
    required String password,
  }) =>
      Input$CustomerActivateInput._({
        r'activationToken': activationToken,
        r'password': password,
      });

  Input$CustomerActivateInput._(this._$data);

  factory Input$CustomerActivateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$activationToken = data['activationToken'];
    result$data['activationToken'] = (l$activationToken as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    return Input$CustomerActivateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get activationToken => (_$data['activationToken'] as String);

  String get password => (_$data['password'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$activationToken = activationToken;
    result$data['activationToken'] = l$activationToken;
    final l$password = password;
    result$data['password'] = l$password;
    return result$data;
  }

  CopyWith$Input$CustomerActivateInput<Input$CustomerActivateInput>
      get copyWith => CopyWith$Input$CustomerActivateInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CustomerActivateInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$activationToken = activationToken;
    final lOther$activationToken = other.activationToken;
    if (l$activationToken != lOther$activationToken) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$activationToken = activationToken;
    final l$password = password;
    return Object.hashAll([
      l$activationToken,
      l$password,
    ]);
  }
}

abstract class CopyWith$Input$CustomerActivateInput<TRes> {
  factory CopyWith$Input$CustomerActivateInput(
    Input$CustomerActivateInput instance,
    TRes Function(Input$CustomerActivateInput) then,
  ) = _CopyWithImpl$Input$CustomerActivateInput;

  factory CopyWith$Input$CustomerActivateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CustomerActivateInput;

  TRes call({
    String? activationToken,
    String? password,
  });
}

class _CopyWithImpl$Input$CustomerActivateInput<TRes>
    implements CopyWith$Input$CustomerActivateInput<TRes> {
  _CopyWithImpl$Input$CustomerActivateInput(
    this._instance,
    this._then,
  );

  final Input$CustomerActivateInput _instance;

  final TRes Function(Input$CustomerActivateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? activationToken = _undefined,
    Object? password = _undefined,
  }) =>
      _then(Input$CustomerActivateInput._({
        ..._instance._$data,
        if (activationToken != _undefined && activationToken != null)
          'activationToken': (activationToken as String),
        if (password != _undefined && password != null)
          'password': (password as String),
      }));
}

class _CopyWithStubImpl$Input$CustomerActivateInput<TRes>
    implements CopyWith$Input$CustomerActivateInput<TRes> {
  _CopyWithStubImpl$Input$CustomerActivateInput(this._res);

  TRes _res;

  call({
    String? activationToken,
    String? password,
  }) =>
      _res;
}

class Input$CustomerCreateInput {
  factory Input$CustomerCreateInput({
    String? firstName,
    String? lastName,
    required String email,
    String? phone,
    required String password,
    bool? acceptsMarketing,
  }) =>
      Input$CustomerCreateInput._({
        if (firstName != null) r'firstName': firstName,
        if (lastName != null) r'lastName': lastName,
        r'email': email,
        if (phone != null) r'phone': phone,
        r'password': password,
        if (acceptsMarketing != null) r'acceptsMarketing': acceptsMarketing,
      });

  Input$CustomerCreateInput._(this._$data);

  factory Input$CustomerCreateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('firstName')) {
      final l$firstName = data['firstName'];
      result$data['firstName'] = (l$firstName as String?);
    }
    if (data.containsKey('lastName')) {
      final l$lastName = data['lastName'];
      result$data['lastName'] = (l$lastName as String?);
    }
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    if (data.containsKey('phone')) {
      final l$phone = data['phone'];
      result$data['phone'] = (l$phone as String?);
    }
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    if (data.containsKey('acceptsMarketing')) {
      final l$acceptsMarketing = data['acceptsMarketing'];
      result$data['acceptsMarketing'] = (l$acceptsMarketing as bool?);
    }
    return Input$CustomerCreateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get firstName => (_$data['firstName'] as String?);

  String? get lastName => (_$data['lastName'] as String?);

  String get email => (_$data['email'] as String);

  String? get phone => (_$data['phone'] as String?);

  String get password => (_$data['password'] as String);

  bool? get acceptsMarketing => (_$data['acceptsMarketing'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('firstName')) {
      final l$firstName = firstName;
      result$data['firstName'] = l$firstName;
    }
    if (_$data.containsKey('lastName')) {
      final l$lastName = lastName;
      result$data['lastName'] = l$lastName;
    }
    final l$email = email;
    result$data['email'] = l$email;
    if (_$data.containsKey('phone')) {
      final l$phone = phone;
      result$data['phone'] = l$phone;
    }
    final l$password = password;
    result$data['password'] = l$password;
    if (_$data.containsKey('acceptsMarketing')) {
      final l$acceptsMarketing = acceptsMarketing;
      result$data['acceptsMarketing'] = l$acceptsMarketing;
    }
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
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (_$data.containsKey('firstName') !=
        other._$data.containsKey('firstName')) {
      return false;
    }
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (_$data.containsKey('lastName') !=
        other._$data.containsKey('lastName')) {
      return false;
    }
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (_$data.containsKey('phone') != other._$data.containsKey('phone')) {
      return false;
    }
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$acceptsMarketing = acceptsMarketing;
    final lOther$acceptsMarketing = other.acceptsMarketing;
    if (_$data.containsKey('acceptsMarketing') !=
        other._$data.containsKey('acceptsMarketing')) {
      return false;
    }
    if (l$acceptsMarketing != lOther$acceptsMarketing) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$email = email;
    final l$phone = phone;
    final l$password = password;
    final l$acceptsMarketing = acceptsMarketing;
    return Object.hashAll([
      _$data.containsKey('firstName') ? l$firstName : const {},
      _$data.containsKey('lastName') ? l$lastName : const {},
      l$email,
      _$data.containsKey('phone') ? l$phone : const {},
      l$password,
      _$data.containsKey('acceptsMarketing') ? l$acceptsMarketing : const {},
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
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? password,
    bool? acceptsMarketing,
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
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? password = _undefined,
    Object? acceptsMarketing = _undefined,
  }) =>
      _then(Input$CustomerCreateInput._({
        ..._instance._$data,
        if (firstName != _undefined) 'firstName': (firstName as String?),
        if (lastName != _undefined) 'lastName': (lastName as String?),
        if (email != _undefined && email != null) 'email': (email as String),
        if (phone != _undefined) 'phone': (phone as String?),
        if (password != _undefined && password != null)
          'password': (password as String),
        if (acceptsMarketing != _undefined)
          'acceptsMarketing': (acceptsMarketing as bool?),
      }));
}

class _CopyWithStubImpl$Input$CustomerCreateInput<TRes>
    implements CopyWith$Input$CustomerCreateInput<TRes> {
  _CopyWithStubImpl$Input$CustomerCreateInput(this._res);

  TRes _res;

  call({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? password,
    bool? acceptsMarketing,
  }) =>
      _res;
}

class Input$CustomerResetInput {
  factory Input$CustomerResetInput({
    required String resetToken,
    required String password,
  }) =>
      Input$CustomerResetInput._({
        r'resetToken': resetToken,
        r'password': password,
      });

  Input$CustomerResetInput._(this._$data);

  factory Input$CustomerResetInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$resetToken = data['resetToken'];
    result$data['resetToken'] = (l$resetToken as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    return Input$CustomerResetInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get resetToken => (_$data['resetToken'] as String);

  String get password => (_$data['password'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$resetToken = resetToken;
    result$data['resetToken'] = l$resetToken;
    final l$password = password;
    result$data['password'] = l$password;
    return result$data;
  }

  CopyWith$Input$CustomerResetInput<Input$CustomerResetInput> get copyWith =>
      CopyWith$Input$CustomerResetInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$CustomerResetInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$resetToken = resetToken;
    final lOther$resetToken = other.resetToken;
    if (l$resetToken != lOther$resetToken) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$resetToken = resetToken;
    final l$password = password;
    return Object.hashAll([
      l$resetToken,
      l$password,
    ]);
  }
}

abstract class CopyWith$Input$CustomerResetInput<TRes> {
  factory CopyWith$Input$CustomerResetInput(
    Input$CustomerResetInput instance,
    TRes Function(Input$CustomerResetInput) then,
  ) = _CopyWithImpl$Input$CustomerResetInput;

  factory CopyWith$Input$CustomerResetInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CustomerResetInput;

  TRes call({
    String? resetToken,
    String? password,
  });
}

class _CopyWithImpl$Input$CustomerResetInput<TRes>
    implements CopyWith$Input$CustomerResetInput<TRes> {
  _CopyWithImpl$Input$CustomerResetInput(
    this._instance,
    this._then,
  );

  final Input$CustomerResetInput _instance;

  final TRes Function(Input$CustomerResetInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? resetToken = _undefined,
    Object? password = _undefined,
  }) =>
      _then(Input$CustomerResetInput._({
        ..._instance._$data,
        if (resetToken != _undefined && resetToken != null)
          'resetToken': (resetToken as String),
        if (password != _undefined && password != null)
          'password': (password as String),
      }));
}

class _CopyWithStubImpl$Input$CustomerResetInput<TRes>
    implements CopyWith$Input$CustomerResetInput<TRes> {
  _CopyWithStubImpl$Input$CustomerResetInput(this._res);

  TRes _res;

  call({
    String? resetToken,
    String? password,
  }) =>
      _res;
}

class Input$CustomerUpdateInput {
  factory Input$CustomerUpdateInput({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? password,
    bool? acceptsMarketing,
  }) =>
      Input$CustomerUpdateInput._({
        if (firstName != null) r'firstName': firstName,
        if (lastName != null) r'lastName': lastName,
        if (email != null) r'email': email,
        if (phone != null) r'phone': phone,
        if (password != null) r'password': password,
        if (acceptsMarketing != null) r'acceptsMarketing': acceptsMarketing,
      });

  Input$CustomerUpdateInput._(this._$data);

  factory Input$CustomerUpdateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('firstName')) {
      final l$firstName = data['firstName'];
      result$data['firstName'] = (l$firstName as String?);
    }
    if (data.containsKey('lastName')) {
      final l$lastName = data['lastName'];
      result$data['lastName'] = (l$lastName as String?);
    }
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('phone')) {
      final l$phone = data['phone'];
      result$data['phone'] = (l$phone as String?);
    }
    if (data.containsKey('password')) {
      final l$password = data['password'];
      result$data['password'] = (l$password as String?);
    }
    if (data.containsKey('acceptsMarketing')) {
      final l$acceptsMarketing = data['acceptsMarketing'];
      result$data['acceptsMarketing'] = (l$acceptsMarketing as bool?);
    }
    return Input$CustomerUpdateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get firstName => (_$data['firstName'] as String?);

  String? get lastName => (_$data['lastName'] as String?);

  String? get email => (_$data['email'] as String?);

  String? get phone => (_$data['phone'] as String?);

  String? get password => (_$data['password'] as String?);

  bool? get acceptsMarketing => (_$data['acceptsMarketing'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('firstName')) {
      final l$firstName = firstName;
      result$data['firstName'] = l$firstName;
    }
    if (_$data.containsKey('lastName')) {
      final l$lastName = lastName;
      result$data['lastName'] = l$lastName;
    }
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('phone')) {
      final l$phone = phone;
      result$data['phone'] = l$phone;
    }
    if (_$data.containsKey('password')) {
      final l$password = password;
      result$data['password'] = l$password;
    }
    if (_$data.containsKey('acceptsMarketing')) {
      final l$acceptsMarketing = acceptsMarketing;
      result$data['acceptsMarketing'] = l$acceptsMarketing;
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
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (_$data.containsKey('firstName') !=
        other._$data.containsKey('firstName')) {
      return false;
    }
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (_$data.containsKey('lastName') !=
        other._$data.containsKey('lastName')) {
      return false;
    }
    if (l$lastName != lOther$lastName) {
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
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (_$data.containsKey('phone') != other._$data.containsKey('phone')) {
      return false;
    }
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (_$data.containsKey('password') !=
        other._$data.containsKey('password')) {
      return false;
    }
    if (l$password != lOther$password) {
      return false;
    }
    final l$acceptsMarketing = acceptsMarketing;
    final lOther$acceptsMarketing = other.acceptsMarketing;
    if (_$data.containsKey('acceptsMarketing') !=
        other._$data.containsKey('acceptsMarketing')) {
      return false;
    }
    if (l$acceptsMarketing != lOther$acceptsMarketing) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$email = email;
    final l$phone = phone;
    final l$password = password;
    final l$acceptsMarketing = acceptsMarketing;
    return Object.hashAll([
      _$data.containsKey('firstName') ? l$firstName : const {},
      _$data.containsKey('lastName') ? l$lastName : const {},
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('phone') ? l$phone : const {},
      _$data.containsKey('password') ? l$password : const {},
      _$data.containsKey('acceptsMarketing') ? l$acceptsMarketing : const {},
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
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? password,
    bool? acceptsMarketing,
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
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phone = _undefined,
    Object? password = _undefined,
    Object? acceptsMarketing = _undefined,
  }) =>
      _then(Input$CustomerUpdateInput._({
        ..._instance._$data,
        if (firstName != _undefined) 'firstName': (firstName as String?),
        if (lastName != _undefined) 'lastName': (lastName as String?),
        if (email != _undefined) 'email': (email as String?),
        if (phone != _undefined) 'phone': (phone as String?),
        if (password != _undefined) 'password': (password as String?),
        if (acceptsMarketing != _undefined)
          'acceptsMarketing': (acceptsMarketing as bool?),
      }));
}

class _CopyWithStubImpl$Input$CustomerUpdateInput<TRes>
    implements CopyWith$Input$CustomerUpdateInput<TRes> {
  _CopyWithStubImpl$Input$CustomerUpdateInput(this._res);

  TRes _res;

  call({
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? password,
    bool? acceptsMarketing,
  }) =>
      _res;
}

class Input$DeliveryAddressInput {
  factory Input$DeliveryAddressInput({
    Input$MailingAddressInput? deliveryAddress,
    String? customerAddressId,
  }) =>
      Input$DeliveryAddressInput._({
        if (deliveryAddress != null) r'deliveryAddress': deliveryAddress,
        if (customerAddressId != null) r'customerAddressId': customerAddressId,
      });

  Input$DeliveryAddressInput._(this._$data);

  factory Input$DeliveryAddressInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('deliveryAddress')) {
      final l$deliveryAddress = data['deliveryAddress'];
      result$data['deliveryAddress'] = l$deliveryAddress == null
          ? null
          : Input$MailingAddressInput.fromJson(
              (l$deliveryAddress as Map<String, dynamic>));
    }
    if (data.containsKey('customerAddressId')) {
      final l$customerAddressId = data['customerAddressId'];
      result$data['customerAddressId'] = (l$customerAddressId as String?);
    }
    return Input$DeliveryAddressInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MailingAddressInput? get deliveryAddress =>
      (_$data['deliveryAddress'] as Input$MailingAddressInput?);

  String? get customerAddressId => (_$data['customerAddressId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('deliveryAddress')) {
      final l$deliveryAddress = deliveryAddress;
      result$data['deliveryAddress'] = l$deliveryAddress?.toJson();
    }
    if (_$data.containsKey('customerAddressId')) {
      final l$customerAddressId = customerAddressId;
      result$data['customerAddressId'] = l$customerAddressId;
    }
    return result$data;
  }

  CopyWith$Input$DeliveryAddressInput<Input$DeliveryAddressInput>
      get copyWith => CopyWith$Input$DeliveryAddressInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$DeliveryAddressInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryAddress = deliveryAddress;
    final lOther$deliveryAddress = other.deliveryAddress;
    if (_$data.containsKey('deliveryAddress') !=
        other._$data.containsKey('deliveryAddress')) {
      return false;
    }
    if (l$deliveryAddress != lOther$deliveryAddress) {
      return false;
    }
    final l$customerAddressId = customerAddressId;
    final lOther$customerAddressId = other.customerAddressId;
    if (_$data.containsKey('customerAddressId') !=
        other._$data.containsKey('customerAddressId')) {
      return false;
    }
    if (l$customerAddressId != lOther$customerAddressId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deliveryAddress = deliveryAddress;
    final l$customerAddressId = customerAddressId;
    return Object.hashAll([
      _$data.containsKey('deliveryAddress') ? l$deliveryAddress : const {},
      _$data.containsKey('customerAddressId') ? l$customerAddressId : const {},
    ]);
  }
}

abstract class CopyWith$Input$DeliveryAddressInput<TRes> {
  factory CopyWith$Input$DeliveryAddressInput(
    Input$DeliveryAddressInput instance,
    TRes Function(Input$DeliveryAddressInput) then,
  ) = _CopyWithImpl$Input$DeliveryAddressInput;

  factory CopyWith$Input$DeliveryAddressInput.stub(TRes res) =
      _CopyWithStubImpl$Input$DeliveryAddressInput;

  TRes call({
    Input$MailingAddressInput? deliveryAddress,
    String? customerAddressId,
  });
  CopyWith$Input$MailingAddressInput<TRes> get deliveryAddress;
}

class _CopyWithImpl$Input$DeliveryAddressInput<TRes>
    implements CopyWith$Input$DeliveryAddressInput<TRes> {
  _CopyWithImpl$Input$DeliveryAddressInput(
    this._instance,
    this._then,
  );

  final Input$DeliveryAddressInput _instance;

  final TRes Function(Input$DeliveryAddressInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deliveryAddress = _undefined,
    Object? customerAddressId = _undefined,
  }) =>
      _then(Input$DeliveryAddressInput._({
        ..._instance._$data,
        if (deliveryAddress != _undefined)
          'deliveryAddress': (deliveryAddress as Input$MailingAddressInput?),
        if (customerAddressId != _undefined)
          'customerAddressId': (customerAddressId as String?),
      }));

  CopyWith$Input$MailingAddressInput<TRes> get deliveryAddress {
    final local$deliveryAddress = _instance.deliveryAddress;
    return local$deliveryAddress == null
        ? CopyWith$Input$MailingAddressInput.stub(_then(_instance))
        : CopyWith$Input$MailingAddressInput(
            local$deliveryAddress, (e) => call(deliveryAddress: e));
  }
}

class _CopyWithStubImpl$Input$DeliveryAddressInput<TRes>
    implements CopyWith$Input$DeliveryAddressInput<TRes> {
  _CopyWithStubImpl$Input$DeliveryAddressInput(this._res);

  TRes _res;

  call({
    Input$MailingAddressInput? deliveryAddress,
    String? customerAddressId,
  }) =>
      _res;

  CopyWith$Input$MailingAddressInput<TRes> get deliveryAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);
}

class Input$GeoCoordinateInput {
  factory Input$GeoCoordinateInput({
    required double latitude,
    required double longitude,
  }) =>
      Input$GeoCoordinateInput._({
        r'latitude': latitude,
        r'longitude': longitude,
      });

  Input$GeoCoordinateInput._(this._$data);

  factory Input$GeoCoordinateInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$latitude = data['latitude'];
    result$data['latitude'] = (l$latitude as num).toDouble();
    final l$longitude = data['longitude'];
    result$data['longitude'] = (l$longitude as num).toDouble();
    return Input$GeoCoordinateInput._(result$data);
  }

  Map<String, dynamic> _$data;

  double get latitude => (_$data['latitude'] as double);

  double get longitude => (_$data['longitude'] as double);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$latitude = latitude;
    result$data['latitude'] = l$latitude;
    final l$longitude = longitude;
    result$data['longitude'] = l$longitude;
    return result$data;
  }

  CopyWith$Input$GeoCoordinateInput<Input$GeoCoordinateInput> get copyWith =>
      CopyWith$Input$GeoCoordinateInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$GeoCoordinateInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$latitude = latitude;
    final lOther$latitude = other.latitude;
    if (l$latitude != lOther$latitude) {
      return false;
    }
    final l$longitude = longitude;
    final lOther$longitude = other.longitude;
    if (l$longitude != lOther$longitude) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$latitude = latitude;
    final l$longitude = longitude;
    return Object.hashAll([
      l$latitude,
      l$longitude,
    ]);
  }
}

abstract class CopyWith$Input$GeoCoordinateInput<TRes> {
  factory CopyWith$Input$GeoCoordinateInput(
    Input$GeoCoordinateInput instance,
    TRes Function(Input$GeoCoordinateInput) then,
  ) = _CopyWithImpl$Input$GeoCoordinateInput;

  factory CopyWith$Input$GeoCoordinateInput.stub(TRes res) =
      _CopyWithStubImpl$Input$GeoCoordinateInput;

  TRes call({
    double? latitude,
    double? longitude,
  });
}

class _CopyWithImpl$Input$GeoCoordinateInput<TRes>
    implements CopyWith$Input$GeoCoordinateInput<TRes> {
  _CopyWithImpl$Input$GeoCoordinateInput(
    this._instance,
    this._then,
  );

  final Input$GeoCoordinateInput _instance;

  final TRes Function(Input$GeoCoordinateInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? latitude = _undefined,
    Object? longitude = _undefined,
  }) =>
      _then(Input$GeoCoordinateInput._({
        ..._instance._$data,
        if (latitude != _undefined && latitude != null)
          'latitude': (latitude as double),
        if (longitude != _undefined && longitude != null)
          'longitude': (longitude as double),
      }));
}

class _CopyWithStubImpl$Input$GeoCoordinateInput<TRes>
    implements CopyWith$Input$GeoCoordinateInput<TRes> {
  _CopyWithStubImpl$Input$GeoCoordinateInput(this._res);

  TRes _res;

  call({
    double? latitude,
    double? longitude,
  }) =>
      _res;
}

class Input$HasMetafieldsIdentifier {
  factory Input$HasMetafieldsIdentifier({
    String? namespace,
    required String key,
  }) =>
      Input$HasMetafieldsIdentifier._({
        if (namespace != null) r'namespace': namespace,
        r'key': key,
      });

  Input$HasMetafieldsIdentifier._(this._$data);

  factory Input$HasMetafieldsIdentifier.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('namespace')) {
      final l$namespace = data['namespace'];
      result$data['namespace'] = (l$namespace as String?);
    }
    final l$key = data['key'];
    result$data['key'] = (l$key as String);
    return Input$HasMetafieldsIdentifier._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get namespace => (_$data['namespace'] as String?);

  String get key => (_$data['key'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('namespace')) {
      final l$namespace = namespace;
      result$data['namespace'] = l$namespace;
    }
    final l$key = key;
    result$data['key'] = l$key;
    return result$data;
  }

  CopyWith$Input$HasMetafieldsIdentifier<Input$HasMetafieldsIdentifier>
      get copyWith => CopyWith$Input$HasMetafieldsIdentifier(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$HasMetafieldsIdentifier) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$namespace = namespace;
    final lOther$namespace = other.namespace;
    if (_$data.containsKey('namespace') !=
        other._$data.containsKey('namespace')) {
      return false;
    }
    if (l$namespace != lOther$namespace) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$namespace = namespace;
    final l$key = key;
    return Object.hashAll([
      _$data.containsKey('namespace') ? l$namespace : const {},
      l$key,
    ]);
  }
}

abstract class CopyWith$Input$HasMetafieldsIdentifier<TRes> {
  factory CopyWith$Input$HasMetafieldsIdentifier(
    Input$HasMetafieldsIdentifier instance,
    TRes Function(Input$HasMetafieldsIdentifier) then,
  ) = _CopyWithImpl$Input$HasMetafieldsIdentifier;

  factory CopyWith$Input$HasMetafieldsIdentifier.stub(TRes res) =
      _CopyWithStubImpl$Input$HasMetafieldsIdentifier;

  TRes call({
    String? namespace,
    String? key,
  });
}

class _CopyWithImpl$Input$HasMetafieldsIdentifier<TRes>
    implements CopyWith$Input$HasMetafieldsIdentifier<TRes> {
  _CopyWithImpl$Input$HasMetafieldsIdentifier(
    this._instance,
    this._then,
  );

  final Input$HasMetafieldsIdentifier _instance;

  final TRes Function(Input$HasMetafieldsIdentifier) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? namespace = _undefined,
    Object? key = _undefined,
  }) =>
      _then(Input$HasMetafieldsIdentifier._({
        ..._instance._$data,
        if (namespace != _undefined) 'namespace': (namespace as String?),
        if (key != _undefined && key != null) 'key': (key as String),
      }));
}

class _CopyWithStubImpl$Input$HasMetafieldsIdentifier<TRes>
    implements CopyWith$Input$HasMetafieldsIdentifier<TRes> {
  _CopyWithStubImpl$Input$HasMetafieldsIdentifier(this._res);

  TRes _res;

  call({
    String? namespace,
    String? key,
  }) =>
      _res;
}

class Input$ImageTransformInput {
  factory Input$ImageTransformInput({
    Enum$CropRegion? crop,
    int? maxWidth,
    int? maxHeight,
    int? scale,
    Enum$ImageContentType? preferredContentType,
  }) =>
      Input$ImageTransformInput._({
        if (crop != null) r'crop': crop,
        if (maxWidth != null) r'maxWidth': maxWidth,
        if (maxHeight != null) r'maxHeight': maxHeight,
        if (scale != null) r'scale': scale,
        if (preferredContentType != null)
          r'preferredContentType': preferredContentType,
      });

  Input$ImageTransformInput._(this._$data);

  factory Input$ImageTransformInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('crop')) {
      final l$crop = data['crop'];
      result$data['crop'] =
          l$crop == null ? null : fromJson$Enum$CropRegion((l$crop as String));
    }
    if (data.containsKey('maxWidth')) {
      final l$maxWidth = data['maxWidth'];
      result$data['maxWidth'] = (l$maxWidth as int?);
    }
    if (data.containsKey('maxHeight')) {
      final l$maxHeight = data['maxHeight'];
      result$data['maxHeight'] = (l$maxHeight as int?);
    }
    if (data.containsKey('scale')) {
      final l$scale = data['scale'];
      result$data['scale'] = (l$scale as int?);
    }
    if (data.containsKey('preferredContentType')) {
      final l$preferredContentType = data['preferredContentType'];
      result$data['preferredContentType'] = l$preferredContentType == null
          ? null
          : fromJson$Enum$ImageContentType((l$preferredContentType as String));
    }
    return Input$ImageTransformInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$CropRegion? get crop => (_$data['crop'] as Enum$CropRegion?);

  int? get maxWidth => (_$data['maxWidth'] as int?);

  int? get maxHeight => (_$data['maxHeight'] as int?);

  int? get scale => (_$data['scale'] as int?);

  Enum$ImageContentType? get preferredContentType =>
      (_$data['preferredContentType'] as Enum$ImageContentType?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('crop')) {
      final l$crop = crop;
      result$data['crop'] =
          l$crop == null ? null : toJson$Enum$CropRegion(l$crop);
    }
    if (_$data.containsKey('maxWidth')) {
      final l$maxWidth = maxWidth;
      result$data['maxWidth'] = l$maxWidth;
    }
    if (_$data.containsKey('maxHeight')) {
      final l$maxHeight = maxHeight;
      result$data['maxHeight'] = l$maxHeight;
    }
    if (_$data.containsKey('scale')) {
      final l$scale = scale;
      result$data['scale'] = l$scale;
    }
    if (_$data.containsKey('preferredContentType')) {
      final l$preferredContentType = preferredContentType;
      result$data['preferredContentType'] = l$preferredContentType == null
          ? null
          : toJson$Enum$ImageContentType(l$preferredContentType);
    }
    return result$data;
  }

  CopyWith$Input$ImageTransformInput<Input$ImageTransformInput> get copyWith =>
      CopyWith$Input$ImageTransformInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ImageTransformInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$crop = crop;
    final lOther$crop = other.crop;
    if (_$data.containsKey('crop') != other._$data.containsKey('crop')) {
      return false;
    }
    if (l$crop != lOther$crop) {
      return false;
    }
    final l$maxWidth = maxWidth;
    final lOther$maxWidth = other.maxWidth;
    if (_$data.containsKey('maxWidth') !=
        other._$data.containsKey('maxWidth')) {
      return false;
    }
    if (l$maxWidth != lOther$maxWidth) {
      return false;
    }
    final l$maxHeight = maxHeight;
    final lOther$maxHeight = other.maxHeight;
    if (_$data.containsKey('maxHeight') !=
        other._$data.containsKey('maxHeight')) {
      return false;
    }
    if (l$maxHeight != lOther$maxHeight) {
      return false;
    }
    final l$scale = scale;
    final lOther$scale = other.scale;
    if (_$data.containsKey('scale') != other._$data.containsKey('scale')) {
      return false;
    }
    if (l$scale != lOther$scale) {
      return false;
    }
    final l$preferredContentType = preferredContentType;
    final lOther$preferredContentType = other.preferredContentType;
    if (_$data.containsKey('preferredContentType') !=
        other._$data.containsKey('preferredContentType')) {
      return false;
    }
    if (l$preferredContentType != lOther$preferredContentType) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$crop = crop;
    final l$maxWidth = maxWidth;
    final l$maxHeight = maxHeight;
    final l$scale = scale;
    final l$preferredContentType = preferredContentType;
    return Object.hashAll([
      _$data.containsKey('crop') ? l$crop : const {},
      _$data.containsKey('maxWidth') ? l$maxWidth : const {},
      _$data.containsKey('maxHeight') ? l$maxHeight : const {},
      _$data.containsKey('scale') ? l$scale : const {},
      _$data.containsKey('preferredContentType')
          ? l$preferredContentType
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$ImageTransformInput<TRes> {
  factory CopyWith$Input$ImageTransformInput(
    Input$ImageTransformInput instance,
    TRes Function(Input$ImageTransformInput) then,
  ) = _CopyWithImpl$Input$ImageTransformInput;

  factory CopyWith$Input$ImageTransformInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ImageTransformInput;

  TRes call({
    Enum$CropRegion? crop,
    int? maxWidth,
    int? maxHeight,
    int? scale,
    Enum$ImageContentType? preferredContentType,
  });
}

class _CopyWithImpl$Input$ImageTransformInput<TRes>
    implements CopyWith$Input$ImageTransformInput<TRes> {
  _CopyWithImpl$Input$ImageTransformInput(
    this._instance,
    this._then,
  );

  final Input$ImageTransformInput _instance;

  final TRes Function(Input$ImageTransformInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? crop = _undefined,
    Object? maxWidth = _undefined,
    Object? maxHeight = _undefined,
    Object? scale = _undefined,
    Object? preferredContentType = _undefined,
  }) =>
      _then(Input$ImageTransformInput._({
        ..._instance._$data,
        if (crop != _undefined) 'crop': (crop as Enum$CropRegion?),
        if (maxWidth != _undefined) 'maxWidth': (maxWidth as int?),
        if (maxHeight != _undefined) 'maxHeight': (maxHeight as int?),
        if (scale != _undefined) 'scale': (scale as int?),
        if (preferredContentType != _undefined)
          'preferredContentType':
              (preferredContentType as Enum$ImageContentType?),
      }));
}

class _CopyWithStubImpl$Input$ImageTransformInput<TRes>
    implements CopyWith$Input$ImageTransformInput<TRes> {
  _CopyWithStubImpl$Input$ImageTransformInput(this._res);

  TRes _res;

  call({
    Enum$CropRegion? crop,
    int? maxWidth,
    int? maxHeight,
    int? scale,
    Enum$ImageContentType? preferredContentType,
  }) =>
      _res;
}

class Input$MailingAddressInput {
  factory Input$MailingAddressInput({
    String? address1,
    String? address2,
    String? city,
    String? company,
    String? country,
    String? firstName,
    String? lastName,
    String? phone,
    String? province,
    String? zip,
  }) =>
      Input$MailingAddressInput._({
        if (address1 != null) r'address1': address1,
        if (address2 != null) r'address2': address2,
        if (city != null) r'city': city,
        if (company != null) r'company': company,
        if (country != null) r'country': country,
        if (firstName != null) r'firstName': firstName,
        if (lastName != null) r'lastName': lastName,
        if (phone != null) r'phone': phone,
        if (province != null) r'province': province,
        if (zip != null) r'zip': zip,
      });

  Input$MailingAddressInput._(this._$data);

  factory Input$MailingAddressInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('address1')) {
      final l$address1 = data['address1'];
      result$data['address1'] = (l$address1 as String?);
    }
    if (data.containsKey('address2')) {
      final l$address2 = data['address2'];
      result$data['address2'] = (l$address2 as String?);
    }
    if (data.containsKey('city')) {
      final l$city = data['city'];
      result$data['city'] = (l$city as String?);
    }
    if (data.containsKey('company')) {
      final l$company = data['company'];
      result$data['company'] = (l$company as String?);
    }
    if (data.containsKey('country')) {
      final l$country = data['country'];
      result$data['country'] = (l$country as String?);
    }
    if (data.containsKey('firstName')) {
      final l$firstName = data['firstName'];
      result$data['firstName'] = (l$firstName as String?);
    }
    if (data.containsKey('lastName')) {
      final l$lastName = data['lastName'];
      result$data['lastName'] = (l$lastName as String?);
    }
    if (data.containsKey('phone')) {
      final l$phone = data['phone'];
      result$data['phone'] = (l$phone as String?);
    }
    if (data.containsKey('province')) {
      final l$province = data['province'];
      result$data['province'] = (l$province as String?);
    }
    if (data.containsKey('zip')) {
      final l$zip = data['zip'];
      result$data['zip'] = (l$zip as String?);
    }
    return Input$MailingAddressInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get address1 => (_$data['address1'] as String?);

  String? get address2 => (_$data['address2'] as String?);

  String? get city => (_$data['city'] as String?);

  String? get company => (_$data['company'] as String?);

  String? get country => (_$data['country'] as String?);

  String? get firstName => (_$data['firstName'] as String?);

  String? get lastName => (_$data['lastName'] as String?);

  String? get phone => (_$data['phone'] as String?);

  String? get province => (_$data['province'] as String?);

  String? get zip => (_$data['zip'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('address1')) {
      final l$address1 = address1;
      result$data['address1'] = l$address1;
    }
    if (_$data.containsKey('address2')) {
      final l$address2 = address2;
      result$data['address2'] = l$address2;
    }
    if (_$data.containsKey('city')) {
      final l$city = city;
      result$data['city'] = l$city;
    }
    if (_$data.containsKey('company')) {
      final l$company = company;
      result$data['company'] = l$company;
    }
    if (_$data.containsKey('country')) {
      final l$country = country;
      result$data['country'] = l$country;
    }
    if (_$data.containsKey('firstName')) {
      final l$firstName = firstName;
      result$data['firstName'] = l$firstName;
    }
    if (_$data.containsKey('lastName')) {
      final l$lastName = lastName;
      result$data['lastName'] = l$lastName;
    }
    if (_$data.containsKey('phone')) {
      final l$phone = phone;
      result$data['phone'] = l$phone;
    }
    if (_$data.containsKey('province')) {
      final l$province = province;
      result$data['province'] = l$province;
    }
    if (_$data.containsKey('zip')) {
      final l$zip = zip;
      result$data['zip'] = l$zip;
    }
    return result$data;
  }

  CopyWith$Input$MailingAddressInput<Input$MailingAddressInput> get copyWith =>
      CopyWith$Input$MailingAddressInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$MailingAddressInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address1 = address1;
    final lOther$address1 = other.address1;
    if (_$data.containsKey('address1') !=
        other._$data.containsKey('address1')) {
      return false;
    }
    if (l$address1 != lOther$address1) {
      return false;
    }
    final l$address2 = address2;
    final lOther$address2 = other.address2;
    if (_$data.containsKey('address2') !=
        other._$data.containsKey('address2')) {
      return false;
    }
    if (l$address2 != lOther$address2) {
      return false;
    }
    final l$city = city;
    final lOther$city = other.city;
    if (_$data.containsKey('city') != other._$data.containsKey('city')) {
      return false;
    }
    if (l$city != lOther$city) {
      return false;
    }
    final l$company = company;
    final lOther$company = other.company;
    if (_$data.containsKey('company') != other._$data.containsKey('company')) {
      return false;
    }
    if (l$company != lOther$company) {
      return false;
    }
    final l$country = country;
    final lOther$country = other.country;
    if (_$data.containsKey('country') != other._$data.containsKey('country')) {
      return false;
    }
    if (l$country != lOther$country) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (_$data.containsKey('firstName') !=
        other._$data.containsKey('firstName')) {
      return false;
    }
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (_$data.containsKey('lastName') !=
        other._$data.containsKey('lastName')) {
      return false;
    }
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$phone = phone;
    final lOther$phone = other.phone;
    if (_$data.containsKey('phone') != other._$data.containsKey('phone')) {
      return false;
    }
    if (l$phone != lOther$phone) {
      return false;
    }
    final l$province = province;
    final lOther$province = other.province;
    if (_$data.containsKey('province') !=
        other._$data.containsKey('province')) {
      return false;
    }
    if (l$province != lOther$province) {
      return false;
    }
    final l$zip = zip;
    final lOther$zip = other.zip;
    if (_$data.containsKey('zip') != other._$data.containsKey('zip')) {
      return false;
    }
    if (l$zip != lOther$zip) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$address1 = address1;
    final l$address2 = address2;
    final l$city = city;
    final l$company = company;
    final l$country = country;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$phone = phone;
    final l$province = province;
    final l$zip = zip;
    return Object.hashAll([
      _$data.containsKey('address1') ? l$address1 : const {},
      _$data.containsKey('address2') ? l$address2 : const {},
      _$data.containsKey('city') ? l$city : const {},
      _$data.containsKey('company') ? l$company : const {},
      _$data.containsKey('country') ? l$country : const {},
      _$data.containsKey('firstName') ? l$firstName : const {},
      _$data.containsKey('lastName') ? l$lastName : const {},
      _$data.containsKey('phone') ? l$phone : const {},
      _$data.containsKey('province') ? l$province : const {},
      _$data.containsKey('zip') ? l$zip : const {},
    ]);
  }
}

abstract class CopyWith$Input$MailingAddressInput<TRes> {
  factory CopyWith$Input$MailingAddressInput(
    Input$MailingAddressInput instance,
    TRes Function(Input$MailingAddressInput) then,
  ) = _CopyWithImpl$Input$MailingAddressInput;

  factory CopyWith$Input$MailingAddressInput.stub(TRes res) =
      _CopyWithStubImpl$Input$MailingAddressInput;

  TRes call({
    String? address1,
    String? address2,
    String? city,
    String? company,
    String? country,
    String? firstName,
    String? lastName,
    String? phone,
    String? province,
    String? zip,
  });
}

class _CopyWithImpl$Input$MailingAddressInput<TRes>
    implements CopyWith$Input$MailingAddressInput<TRes> {
  _CopyWithImpl$Input$MailingAddressInput(
    this._instance,
    this._then,
  );

  final Input$MailingAddressInput _instance;

  final TRes Function(Input$MailingAddressInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address1 = _undefined,
    Object? address2 = _undefined,
    Object? city = _undefined,
    Object? company = _undefined,
    Object? country = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phone = _undefined,
    Object? province = _undefined,
    Object? zip = _undefined,
  }) =>
      _then(Input$MailingAddressInput._({
        ..._instance._$data,
        if (address1 != _undefined) 'address1': (address1 as String?),
        if (address2 != _undefined) 'address2': (address2 as String?),
        if (city != _undefined) 'city': (city as String?),
        if (company != _undefined) 'company': (company as String?),
        if (country != _undefined) 'country': (country as String?),
        if (firstName != _undefined) 'firstName': (firstName as String?),
        if (lastName != _undefined) 'lastName': (lastName as String?),
        if (phone != _undefined) 'phone': (phone as String?),
        if (province != _undefined) 'province': (province as String?),
        if (zip != _undefined) 'zip': (zip as String?),
      }));
}

class _CopyWithStubImpl$Input$MailingAddressInput<TRes>
    implements CopyWith$Input$MailingAddressInput<TRes> {
  _CopyWithStubImpl$Input$MailingAddressInput(this._res);

  TRes _res;

  call({
    String? address1,
    String? address2,
    String? city,
    String? company,
    String? country,
    String? firstName,
    String? lastName,
    String? phone,
    String? province,
    String? zip,
  }) =>
      _res;
}

class Input$MetafieldFilter {
  factory Input$MetafieldFilter({
    required String namespace,
    required String key,
    required String value,
  }) =>
      Input$MetafieldFilter._({
        r'namespace': namespace,
        r'key': key,
        r'value': value,
      });

  Input$MetafieldFilter._(this._$data);

  factory Input$MetafieldFilter.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$namespace = data['namespace'];
    result$data['namespace'] = (l$namespace as String);
    final l$key = data['key'];
    result$data['key'] = (l$key as String);
    final l$value = data['value'];
    result$data['value'] = (l$value as String);
    return Input$MetafieldFilter._(result$data);
  }

  Map<String, dynamic> _$data;

  String get namespace => (_$data['namespace'] as String);

  String get key => (_$data['key'] as String);

  String get value => (_$data['value'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$namespace = namespace;
    result$data['namespace'] = l$namespace;
    final l$key = key;
    result$data['key'] = l$key;
    final l$value = value;
    result$data['value'] = l$value;
    return result$data;
  }

  CopyWith$Input$MetafieldFilter<Input$MetafieldFilter> get copyWith =>
      CopyWith$Input$MetafieldFilter(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$MetafieldFilter) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$namespace = namespace;
    final lOther$namespace = other.namespace;
    if (l$namespace != lOther$namespace) {
      return false;
    }
    final l$key = key;
    final lOther$key = other.key;
    if (l$key != lOther$key) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$namespace = namespace;
    final l$key = key;
    final l$value = value;
    return Object.hashAll([
      l$namespace,
      l$key,
      l$value,
    ]);
  }
}

abstract class CopyWith$Input$MetafieldFilter<TRes> {
  factory CopyWith$Input$MetafieldFilter(
    Input$MetafieldFilter instance,
    TRes Function(Input$MetafieldFilter) then,
  ) = _CopyWithImpl$Input$MetafieldFilter;

  factory CopyWith$Input$MetafieldFilter.stub(TRes res) =
      _CopyWithStubImpl$Input$MetafieldFilter;

  TRes call({
    String? namespace,
    String? key,
    String? value,
  });
}

class _CopyWithImpl$Input$MetafieldFilter<TRes>
    implements CopyWith$Input$MetafieldFilter<TRes> {
  _CopyWithImpl$Input$MetafieldFilter(
    this._instance,
    this._then,
  );

  final Input$MetafieldFilter _instance;

  final TRes Function(Input$MetafieldFilter) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? namespace = _undefined,
    Object? key = _undefined,
    Object? value = _undefined,
  }) =>
      _then(Input$MetafieldFilter._({
        ..._instance._$data,
        if (namespace != _undefined && namespace != null)
          'namespace': (namespace as String),
        if (key != _undefined && key != null) 'key': (key as String),
        if (value != _undefined && value != null) 'value': (value as String),
      }));
}

class _CopyWithStubImpl$Input$MetafieldFilter<TRes>
    implements CopyWith$Input$MetafieldFilter<TRes> {
  _CopyWithStubImpl$Input$MetafieldFilter(this._res);

  TRes _res;

  call({
    String? namespace,
    String? key,
    String? value,
  }) =>
      _res;
}

class Input$MetaobjectHandleInput {
  factory Input$MetaobjectHandleInput({
    required String handle,
    required String type,
  }) =>
      Input$MetaobjectHandleInput._({
        r'handle': handle,
        r'type': type,
      });

  Input$MetaobjectHandleInput._(this._$data);

  factory Input$MetaobjectHandleInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$handle = data['handle'];
    result$data['handle'] = (l$handle as String);
    final l$type = data['type'];
    result$data['type'] = (l$type as String);
    return Input$MetaobjectHandleInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get handle => (_$data['handle'] as String);

  String get type => (_$data['type'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$handle = handle;
    result$data['handle'] = l$handle;
    final l$type = type;
    result$data['type'] = l$type;
    return result$data;
  }

  CopyWith$Input$MetaobjectHandleInput<Input$MetaobjectHandleInput>
      get copyWith => CopyWith$Input$MetaobjectHandleInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$MetaobjectHandleInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$handle = handle;
    final lOther$handle = other.handle;
    if (l$handle != lOther$handle) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$handle = handle;
    final l$type = type;
    return Object.hashAll([
      l$handle,
      l$type,
    ]);
  }
}

abstract class CopyWith$Input$MetaobjectHandleInput<TRes> {
  factory CopyWith$Input$MetaobjectHandleInput(
    Input$MetaobjectHandleInput instance,
    TRes Function(Input$MetaobjectHandleInput) then,
  ) = _CopyWithImpl$Input$MetaobjectHandleInput;

  factory CopyWith$Input$MetaobjectHandleInput.stub(TRes res) =
      _CopyWithStubImpl$Input$MetaobjectHandleInput;

  TRes call({
    String? handle,
    String? type,
  });
}

class _CopyWithImpl$Input$MetaobjectHandleInput<TRes>
    implements CopyWith$Input$MetaobjectHandleInput<TRes> {
  _CopyWithImpl$Input$MetaobjectHandleInput(
    this._instance,
    this._then,
  );

  final Input$MetaobjectHandleInput _instance;

  final TRes Function(Input$MetaobjectHandleInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? handle = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input$MetaobjectHandleInput._({
        ..._instance._$data,
        if (handle != _undefined && handle != null)
          'handle': (handle as String),
        if (type != _undefined && type != null) 'type': (type as String),
      }));
}

class _CopyWithStubImpl$Input$MetaobjectHandleInput<TRes>
    implements CopyWith$Input$MetaobjectHandleInput<TRes> {
  _CopyWithStubImpl$Input$MetaobjectHandleInput(this._res);

  TRes _res;

  call({
    String? handle,
    String? type,
  }) =>
      _res;
}

class Input$MoneyInput {
  factory Input$MoneyInput({
    required String amount,
    required Enum$CurrencyCode currencyCode,
  }) =>
      Input$MoneyInput._({
        r'amount': amount,
        r'currencyCode': currencyCode,
      });

  Input$MoneyInput._(this._$data);

  factory Input$MoneyInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$amount = data['amount'];
    result$data['amount'] = (l$amount as String);
    final l$currencyCode = data['currencyCode'];
    result$data['currencyCode'] =
        fromJson$Enum$CurrencyCode((l$currencyCode as String));
    return Input$MoneyInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get amount => (_$data['amount'] as String);

  Enum$CurrencyCode get currencyCode =>
      (_$data['currencyCode'] as Enum$CurrencyCode);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$amount = amount;
    result$data['amount'] = l$amount;
    final l$currencyCode = currencyCode;
    result$data['currencyCode'] = toJson$Enum$CurrencyCode(l$currencyCode);
    return result$data;
  }

  CopyWith$Input$MoneyInput<Input$MoneyInput> get copyWith =>
      CopyWith$Input$MoneyInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$MoneyInput) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$currencyCode = currencyCode;
    final lOther$currencyCode = other.currencyCode;
    if (l$currencyCode != lOther$currencyCode) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$currencyCode = currencyCode;
    return Object.hashAll([
      l$amount,
      l$currencyCode,
    ]);
  }
}

abstract class CopyWith$Input$MoneyInput<TRes> {
  factory CopyWith$Input$MoneyInput(
    Input$MoneyInput instance,
    TRes Function(Input$MoneyInput) then,
  ) = _CopyWithImpl$Input$MoneyInput;

  factory CopyWith$Input$MoneyInput.stub(TRes res) =
      _CopyWithStubImpl$Input$MoneyInput;

  TRes call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
  });
}

class _CopyWithImpl$Input$MoneyInput<TRes>
    implements CopyWith$Input$MoneyInput<TRes> {
  _CopyWithImpl$Input$MoneyInput(
    this._instance,
    this._then,
  );

  final Input$MoneyInput _instance;

  final TRes Function(Input$MoneyInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? currencyCode = _undefined,
  }) =>
      _then(Input$MoneyInput._({
        ..._instance._$data,
        if (amount != _undefined && amount != null)
          'amount': (amount as String),
        if (currencyCode != _undefined && currencyCode != null)
          'currencyCode': (currencyCode as Enum$CurrencyCode),
      }));
}

class _CopyWithStubImpl$Input$MoneyInput<TRes>
    implements CopyWith$Input$MoneyInput<TRes> {
  _CopyWithStubImpl$Input$MoneyInput(this._res);

  TRes _res;

  call({
    String? amount,
    Enum$CurrencyCode? currencyCode,
  }) =>
      _res;
}

class Input$PriceRangeFilter {
  factory Input$PriceRangeFilter({
    double? min,
    double? max,
  }) =>
      Input$PriceRangeFilter._({
        if (min != null) r'min': min,
        if (max != null) r'max': max,
      });

  Input$PriceRangeFilter._(this._$data);

  factory Input$PriceRangeFilter.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('min')) {
      final l$min = data['min'];
      result$data['min'] = (l$min as num?)?.toDouble();
    }
    if (data.containsKey('max')) {
      final l$max = data['max'];
      result$data['max'] = (l$max as num?)?.toDouble();
    }
    return Input$PriceRangeFilter._(result$data);
  }

  Map<String, dynamic> _$data;

  double? get min => (_$data['min'] as double?);

  double? get max => (_$data['max'] as double?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('min')) {
      final l$min = min;
      result$data['min'] = l$min;
    }
    if (_$data.containsKey('max')) {
      final l$max = max;
      result$data['max'] = l$max;
    }
    return result$data;
  }

  CopyWith$Input$PriceRangeFilter<Input$PriceRangeFilter> get copyWith =>
      CopyWith$Input$PriceRangeFilter(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$PriceRangeFilter) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$min = min;
    final lOther$min = other.min;
    if (_$data.containsKey('min') != other._$data.containsKey('min')) {
      return false;
    }
    if (l$min != lOther$min) {
      return false;
    }
    final l$max = max;
    final lOther$max = other.max;
    if (_$data.containsKey('max') != other._$data.containsKey('max')) {
      return false;
    }
    if (l$max != lOther$max) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$min = min;
    final l$max = max;
    return Object.hashAll([
      _$data.containsKey('min') ? l$min : const {},
      _$data.containsKey('max') ? l$max : const {},
    ]);
  }
}

abstract class CopyWith$Input$PriceRangeFilter<TRes> {
  factory CopyWith$Input$PriceRangeFilter(
    Input$PriceRangeFilter instance,
    TRes Function(Input$PriceRangeFilter) then,
  ) = _CopyWithImpl$Input$PriceRangeFilter;

  factory CopyWith$Input$PriceRangeFilter.stub(TRes res) =
      _CopyWithStubImpl$Input$PriceRangeFilter;

  TRes call({
    double? min,
    double? max,
  });
}

class _CopyWithImpl$Input$PriceRangeFilter<TRes>
    implements CopyWith$Input$PriceRangeFilter<TRes> {
  _CopyWithImpl$Input$PriceRangeFilter(
    this._instance,
    this._then,
  );

  final Input$PriceRangeFilter _instance;

  final TRes Function(Input$PriceRangeFilter) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? min = _undefined,
    Object? max = _undefined,
  }) =>
      _then(Input$PriceRangeFilter._({
        ..._instance._$data,
        if (min != _undefined) 'min': (min as double?),
        if (max != _undefined) 'max': (max as double?),
      }));
}

class _CopyWithStubImpl$Input$PriceRangeFilter<TRes>
    implements CopyWith$Input$PriceRangeFilter<TRes> {
  _CopyWithStubImpl$Input$PriceRangeFilter(this._res);

  TRes _res;

  call({
    double? min,
    double? max,
  }) =>
      _res;
}

class Input$ProductFilter {
  factory Input$ProductFilter({
    bool? available,
    Input$VariantOptionFilter? variantOption,
    String? productType,
    String? productVendor,
    Input$PriceRangeFilter? price,
    Input$MetafieldFilter? productMetafield,
    Input$MetafieldFilter? variantMetafield,
    String? tag,
  }) =>
      Input$ProductFilter._({
        if (available != null) r'available': available,
        if (variantOption != null) r'variantOption': variantOption,
        if (productType != null) r'productType': productType,
        if (productVendor != null) r'productVendor': productVendor,
        if (price != null) r'price': price,
        if (productMetafield != null) r'productMetafield': productMetafield,
        if (variantMetafield != null) r'variantMetafield': variantMetafield,
        if (tag != null) r'tag': tag,
      });

  Input$ProductFilter._(this._$data);

  factory Input$ProductFilter.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('available')) {
      final l$available = data['available'];
      result$data['available'] = (l$available as bool?);
    }
    if (data.containsKey('variantOption')) {
      final l$variantOption = data['variantOption'];
      result$data['variantOption'] = l$variantOption == null
          ? null
          : Input$VariantOptionFilter.fromJson(
              (l$variantOption as Map<String, dynamic>));
    }
    if (data.containsKey('productType')) {
      final l$productType = data['productType'];
      result$data['productType'] = (l$productType as String?);
    }
    if (data.containsKey('productVendor')) {
      final l$productVendor = data['productVendor'];
      result$data['productVendor'] = (l$productVendor as String?);
    }
    if (data.containsKey('price')) {
      final l$price = data['price'];
      result$data['price'] = l$price == null
          ? null
          : Input$PriceRangeFilter.fromJson((l$price as Map<String, dynamic>));
    }
    if (data.containsKey('productMetafield')) {
      final l$productMetafield = data['productMetafield'];
      result$data['productMetafield'] = l$productMetafield == null
          ? null
          : Input$MetafieldFilter.fromJson(
              (l$productMetafield as Map<String, dynamic>));
    }
    if (data.containsKey('variantMetafield')) {
      final l$variantMetafield = data['variantMetafield'];
      result$data['variantMetafield'] = l$variantMetafield == null
          ? null
          : Input$MetafieldFilter.fromJson(
              (l$variantMetafield as Map<String, dynamic>));
    }
    if (data.containsKey('tag')) {
      final l$tag = data['tag'];
      result$data['tag'] = (l$tag as String?);
    }
    return Input$ProductFilter._(result$data);
  }

  Map<String, dynamic> _$data;

  bool? get available => (_$data['available'] as bool?);

  Input$VariantOptionFilter? get variantOption =>
      (_$data['variantOption'] as Input$VariantOptionFilter?);

  String? get productType => (_$data['productType'] as String?);

  String? get productVendor => (_$data['productVendor'] as String?);

  Input$PriceRangeFilter? get price =>
      (_$data['price'] as Input$PriceRangeFilter?);

  Input$MetafieldFilter? get productMetafield =>
      (_$data['productMetafield'] as Input$MetafieldFilter?);

  Input$MetafieldFilter? get variantMetafield =>
      (_$data['variantMetafield'] as Input$MetafieldFilter?);

  String? get tag => (_$data['tag'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('available')) {
      final l$available = available;
      result$data['available'] = l$available;
    }
    if (_$data.containsKey('variantOption')) {
      final l$variantOption = variantOption;
      result$data['variantOption'] = l$variantOption?.toJson();
    }
    if (_$data.containsKey('productType')) {
      final l$productType = productType;
      result$data['productType'] = l$productType;
    }
    if (_$data.containsKey('productVendor')) {
      final l$productVendor = productVendor;
      result$data['productVendor'] = l$productVendor;
    }
    if (_$data.containsKey('price')) {
      final l$price = price;
      result$data['price'] = l$price?.toJson();
    }
    if (_$data.containsKey('productMetafield')) {
      final l$productMetafield = productMetafield;
      result$data['productMetafield'] = l$productMetafield?.toJson();
    }
    if (_$data.containsKey('variantMetafield')) {
      final l$variantMetafield = variantMetafield;
      result$data['variantMetafield'] = l$variantMetafield?.toJson();
    }
    if (_$data.containsKey('tag')) {
      final l$tag = tag;
      result$data['tag'] = l$tag;
    }
    return result$data;
  }

  CopyWith$Input$ProductFilter<Input$ProductFilter> get copyWith =>
      CopyWith$Input$ProductFilter(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ProductFilter) || runtimeType != other.runtimeType) {
      return false;
    }
    final l$available = available;
    final lOther$available = other.available;
    if (_$data.containsKey('available') !=
        other._$data.containsKey('available')) {
      return false;
    }
    if (l$available != lOther$available) {
      return false;
    }
    final l$variantOption = variantOption;
    final lOther$variantOption = other.variantOption;
    if (_$data.containsKey('variantOption') !=
        other._$data.containsKey('variantOption')) {
      return false;
    }
    if (l$variantOption != lOther$variantOption) {
      return false;
    }
    final l$productType = productType;
    final lOther$productType = other.productType;
    if (_$data.containsKey('productType') !=
        other._$data.containsKey('productType')) {
      return false;
    }
    if (l$productType != lOther$productType) {
      return false;
    }
    final l$productVendor = productVendor;
    final lOther$productVendor = other.productVendor;
    if (_$data.containsKey('productVendor') !=
        other._$data.containsKey('productVendor')) {
      return false;
    }
    if (l$productVendor != lOther$productVendor) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (_$data.containsKey('price') != other._$data.containsKey('price')) {
      return false;
    }
    if (l$price != lOther$price) {
      return false;
    }
    final l$productMetafield = productMetafield;
    final lOther$productMetafield = other.productMetafield;
    if (_$data.containsKey('productMetafield') !=
        other._$data.containsKey('productMetafield')) {
      return false;
    }
    if (l$productMetafield != lOther$productMetafield) {
      return false;
    }
    final l$variantMetafield = variantMetafield;
    final lOther$variantMetafield = other.variantMetafield;
    if (_$data.containsKey('variantMetafield') !=
        other._$data.containsKey('variantMetafield')) {
      return false;
    }
    if (l$variantMetafield != lOther$variantMetafield) {
      return false;
    }
    final l$tag = tag;
    final lOther$tag = other.tag;
    if (_$data.containsKey('tag') != other._$data.containsKey('tag')) {
      return false;
    }
    if (l$tag != lOther$tag) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$available = available;
    final l$variantOption = variantOption;
    final l$productType = productType;
    final l$productVendor = productVendor;
    final l$price = price;
    final l$productMetafield = productMetafield;
    final l$variantMetafield = variantMetafield;
    final l$tag = tag;
    return Object.hashAll([
      _$data.containsKey('available') ? l$available : const {},
      _$data.containsKey('variantOption') ? l$variantOption : const {},
      _$data.containsKey('productType') ? l$productType : const {},
      _$data.containsKey('productVendor') ? l$productVendor : const {},
      _$data.containsKey('price') ? l$price : const {},
      _$data.containsKey('productMetafield') ? l$productMetafield : const {},
      _$data.containsKey('variantMetafield') ? l$variantMetafield : const {},
      _$data.containsKey('tag') ? l$tag : const {},
    ]);
  }
}

abstract class CopyWith$Input$ProductFilter<TRes> {
  factory CopyWith$Input$ProductFilter(
    Input$ProductFilter instance,
    TRes Function(Input$ProductFilter) then,
  ) = _CopyWithImpl$Input$ProductFilter;

  factory CopyWith$Input$ProductFilter.stub(TRes res) =
      _CopyWithStubImpl$Input$ProductFilter;

  TRes call({
    bool? available,
    Input$VariantOptionFilter? variantOption,
    String? productType,
    String? productVendor,
    Input$PriceRangeFilter? price,
    Input$MetafieldFilter? productMetafield,
    Input$MetafieldFilter? variantMetafield,
    String? tag,
  });
  CopyWith$Input$VariantOptionFilter<TRes> get variantOption;
  CopyWith$Input$PriceRangeFilter<TRes> get price;
  CopyWith$Input$MetafieldFilter<TRes> get productMetafield;
  CopyWith$Input$MetafieldFilter<TRes> get variantMetafield;
}

class _CopyWithImpl$Input$ProductFilter<TRes>
    implements CopyWith$Input$ProductFilter<TRes> {
  _CopyWithImpl$Input$ProductFilter(
    this._instance,
    this._then,
  );

  final Input$ProductFilter _instance;

  final TRes Function(Input$ProductFilter) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? available = _undefined,
    Object? variantOption = _undefined,
    Object? productType = _undefined,
    Object? productVendor = _undefined,
    Object? price = _undefined,
    Object? productMetafield = _undefined,
    Object? variantMetafield = _undefined,
    Object? tag = _undefined,
  }) =>
      _then(Input$ProductFilter._({
        ..._instance._$data,
        if (available != _undefined) 'available': (available as bool?),
        if (variantOption != _undefined)
          'variantOption': (variantOption as Input$VariantOptionFilter?),
        if (productType != _undefined) 'productType': (productType as String?),
        if (productVendor != _undefined)
          'productVendor': (productVendor as String?),
        if (price != _undefined) 'price': (price as Input$PriceRangeFilter?),
        if (productMetafield != _undefined)
          'productMetafield': (productMetafield as Input$MetafieldFilter?),
        if (variantMetafield != _undefined)
          'variantMetafield': (variantMetafield as Input$MetafieldFilter?),
        if (tag != _undefined) 'tag': (tag as String?),
      }));

  CopyWith$Input$VariantOptionFilter<TRes> get variantOption {
    final local$variantOption = _instance.variantOption;
    return local$variantOption == null
        ? CopyWith$Input$VariantOptionFilter.stub(_then(_instance))
        : CopyWith$Input$VariantOptionFilter(
            local$variantOption, (e) => call(variantOption: e));
  }

  CopyWith$Input$PriceRangeFilter<TRes> get price {
    final local$price = _instance.price;
    return local$price == null
        ? CopyWith$Input$PriceRangeFilter.stub(_then(_instance))
        : CopyWith$Input$PriceRangeFilter(local$price, (e) => call(price: e));
  }

  CopyWith$Input$MetafieldFilter<TRes> get productMetafield {
    final local$productMetafield = _instance.productMetafield;
    return local$productMetafield == null
        ? CopyWith$Input$MetafieldFilter.stub(_then(_instance))
        : CopyWith$Input$MetafieldFilter(
            local$productMetafield, (e) => call(productMetafield: e));
  }

  CopyWith$Input$MetafieldFilter<TRes> get variantMetafield {
    final local$variantMetafield = _instance.variantMetafield;
    return local$variantMetafield == null
        ? CopyWith$Input$MetafieldFilter.stub(_then(_instance))
        : CopyWith$Input$MetafieldFilter(
            local$variantMetafield, (e) => call(variantMetafield: e));
  }
}

class _CopyWithStubImpl$Input$ProductFilter<TRes>
    implements CopyWith$Input$ProductFilter<TRes> {
  _CopyWithStubImpl$Input$ProductFilter(this._res);

  TRes _res;

  call({
    bool? available,
    Input$VariantOptionFilter? variantOption,
    String? productType,
    String? productVendor,
    Input$PriceRangeFilter? price,
    Input$MetafieldFilter? productMetafield,
    Input$MetafieldFilter? variantMetafield,
    String? tag,
  }) =>
      _res;

  CopyWith$Input$VariantOptionFilter<TRes> get variantOption =>
      CopyWith$Input$VariantOptionFilter.stub(_res);

  CopyWith$Input$PriceRangeFilter<TRes> get price =>
      CopyWith$Input$PriceRangeFilter.stub(_res);

  CopyWith$Input$MetafieldFilter<TRes> get productMetafield =>
      CopyWith$Input$MetafieldFilter.stub(_res);

  CopyWith$Input$MetafieldFilter<TRes> get variantMetafield =>
      CopyWith$Input$MetafieldFilter.stub(_res);
}

class Input$SelectedOptionInput {
  factory Input$SelectedOptionInput({
    required String name,
    required String value,
  }) =>
      Input$SelectedOptionInput._({
        r'name': name,
        r'value': value,
      });

  Input$SelectedOptionInput._(this._$data);

  factory Input$SelectedOptionInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$value = data['value'];
    result$data['value'] = (l$value as String);
    return Input$SelectedOptionInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  String get value => (_$data['value'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    final l$value = value;
    result$data['value'] = l$value;
    return result$data;
  }

  CopyWith$Input$SelectedOptionInput<Input$SelectedOptionInput> get copyWith =>
      CopyWith$Input$SelectedOptionInput(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$SelectedOptionInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$value = value;
    return Object.hashAll([
      l$name,
      l$value,
    ]);
  }
}

abstract class CopyWith$Input$SelectedOptionInput<TRes> {
  factory CopyWith$Input$SelectedOptionInput(
    Input$SelectedOptionInput instance,
    TRes Function(Input$SelectedOptionInput) then,
  ) = _CopyWithImpl$Input$SelectedOptionInput;

  factory CopyWith$Input$SelectedOptionInput.stub(TRes res) =
      _CopyWithStubImpl$Input$SelectedOptionInput;

  TRes call({
    String? name,
    String? value,
  });
}

class _CopyWithImpl$Input$SelectedOptionInput<TRes>
    implements CopyWith$Input$SelectedOptionInput<TRes> {
  _CopyWithImpl$Input$SelectedOptionInput(
    this._instance,
    this._then,
  );

  final Input$SelectedOptionInput _instance;

  final TRes Function(Input$SelectedOptionInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? value = _undefined,
  }) =>
      _then(Input$SelectedOptionInput._({
        ..._instance._$data,
        if (name != _undefined && name != null) 'name': (name as String),
        if (value != _undefined && value != null) 'value': (value as String),
      }));
}

class _CopyWithStubImpl$Input$SelectedOptionInput<TRes>
    implements CopyWith$Input$SelectedOptionInput<TRes> {
  _CopyWithStubImpl$Input$SelectedOptionInput(this._res);

  TRes _res;

  call({
    String? name,
    String? value,
  }) =>
      _res;
}

class Input$ShopPayWalletContentInput {
  factory Input$ShopPayWalletContentInput({
    required Input$MailingAddressInput billingAddress,
    required String sessionToken,
  }) =>
      Input$ShopPayWalletContentInput._({
        r'billingAddress': billingAddress,
        r'sessionToken': sessionToken,
      });

  Input$ShopPayWalletContentInput._(this._$data);

  factory Input$ShopPayWalletContentInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$billingAddress = data['billingAddress'];
    result$data['billingAddress'] = Input$MailingAddressInput.fromJson(
        (l$billingAddress as Map<String, dynamic>));
    final l$sessionToken = data['sessionToken'];
    result$data['sessionToken'] = (l$sessionToken as String);
    return Input$ShopPayWalletContentInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MailingAddressInput get billingAddress =>
      (_$data['billingAddress'] as Input$MailingAddressInput);

  String get sessionToken => (_$data['sessionToken'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$billingAddress = billingAddress;
    result$data['billingAddress'] = l$billingAddress.toJson();
    final l$sessionToken = sessionToken;
    result$data['sessionToken'] = l$sessionToken;
    return result$data;
  }

  CopyWith$Input$ShopPayWalletContentInput<Input$ShopPayWalletContentInput>
      get copyWith => CopyWith$Input$ShopPayWalletContentInput(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$ShopPayWalletContentInput) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$billingAddress = billingAddress;
    final lOther$billingAddress = other.billingAddress;
    if (l$billingAddress != lOther$billingAddress) {
      return false;
    }
    final l$sessionToken = sessionToken;
    final lOther$sessionToken = other.sessionToken;
    if (l$sessionToken != lOther$sessionToken) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$billingAddress = billingAddress;
    final l$sessionToken = sessionToken;
    return Object.hashAll([
      l$billingAddress,
      l$sessionToken,
    ]);
  }
}

abstract class CopyWith$Input$ShopPayWalletContentInput<TRes> {
  factory CopyWith$Input$ShopPayWalletContentInput(
    Input$ShopPayWalletContentInput instance,
    TRes Function(Input$ShopPayWalletContentInput) then,
  ) = _CopyWithImpl$Input$ShopPayWalletContentInput;

  factory CopyWith$Input$ShopPayWalletContentInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ShopPayWalletContentInput;

  TRes call({
    Input$MailingAddressInput? billingAddress,
    String? sessionToken,
  });
  CopyWith$Input$MailingAddressInput<TRes> get billingAddress;
}

class _CopyWithImpl$Input$ShopPayWalletContentInput<TRes>
    implements CopyWith$Input$ShopPayWalletContentInput<TRes> {
  _CopyWithImpl$Input$ShopPayWalletContentInput(
    this._instance,
    this._then,
  );

  final Input$ShopPayWalletContentInput _instance;

  final TRes Function(Input$ShopPayWalletContentInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? billingAddress = _undefined,
    Object? sessionToken = _undefined,
  }) =>
      _then(Input$ShopPayWalletContentInput._({
        ..._instance._$data,
        if (billingAddress != _undefined && billingAddress != null)
          'billingAddress': (billingAddress as Input$MailingAddressInput),
        if (sessionToken != _undefined && sessionToken != null)
          'sessionToken': (sessionToken as String),
      }));

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress {
    final local$billingAddress = _instance.billingAddress;
    return CopyWith$Input$MailingAddressInput(
        local$billingAddress, (e) => call(billingAddress: e));
  }
}

class _CopyWithStubImpl$Input$ShopPayWalletContentInput<TRes>
    implements CopyWith$Input$ShopPayWalletContentInput<TRes> {
  _CopyWithStubImpl$Input$ShopPayWalletContentInput(this._res);

  TRes _res;

  call({
    Input$MailingAddressInput? billingAddress,
    String? sessionToken,
  }) =>
      _res;

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);
}

class Input$TokenizedPaymentInputV3 {
  factory Input$TokenizedPaymentInputV3({
    required Input$MoneyInput paymentAmount,
    required String idempotencyKey,
    required Input$MailingAddressInput billingAddress,
    required String paymentData,
    bool? test,
    String? identifier,
    required Enum$PaymentTokenType type,
  }) =>
      Input$TokenizedPaymentInputV3._({
        r'paymentAmount': paymentAmount,
        r'idempotencyKey': idempotencyKey,
        r'billingAddress': billingAddress,
        r'paymentData': paymentData,
        if (test != null) r'test': test,
        if (identifier != null) r'identifier': identifier,
        r'type': type,
      });

  Input$TokenizedPaymentInputV3._(this._$data);

  factory Input$TokenizedPaymentInputV3.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$paymentAmount = data['paymentAmount'];
    result$data['paymentAmount'] =
        Input$MoneyInput.fromJson((l$paymentAmount as Map<String, dynamic>));
    final l$idempotencyKey = data['idempotencyKey'];
    result$data['idempotencyKey'] = (l$idempotencyKey as String);
    final l$billingAddress = data['billingAddress'];
    result$data['billingAddress'] = Input$MailingAddressInput.fromJson(
        (l$billingAddress as Map<String, dynamic>));
    final l$paymentData = data['paymentData'];
    result$data['paymentData'] = (l$paymentData as String);
    if (data.containsKey('test')) {
      final l$test = data['test'];
      result$data['test'] = (l$test as bool?);
    }
    if (data.containsKey('identifier')) {
      final l$identifier = data['identifier'];
      result$data['identifier'] = (l$identifier as String?);
    }
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$PaymentTokenType((l$type as String));
    return Input$TokenizedPaymentInputV3._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$MoneyInput get paymentAmount =>
      (_$data['paymentAmount'] as Input$MoneyInput);

  String get idempotencyKey => (_$data['idempotencyKey'] as String);

  Input$MailingAddressInput get billingAddress =>
      (_$data['billingAddress'] as Input$MailingAddressInput);

  String get paymentData => (_$data['paymentData'] as String);

  bool? get test => (_$data['test'] as bool?);

  String? get identifier => (_$data['identifier'] as String?);

  Enum$PaymentTokenType get type => (_$data['type'] as Enum$PaymentTokenType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$paymentAmount = paymentAmount;
    result$data['paymentAmount'] = l$paymentAmount.toJson();
    final l$idempotencyKey = idempotencyKey;
    result$data['idempotencyKey'] = l$idempotencyKey;
    final l$billingAddress = billingAddress;
    result$data['billingAddress'] = l$billingAddress.toJson();
    final l$paymentData = paymentData;
    result$data['paymentData'] = l$paymentData;
    if (_$data.containsKey('test')) {
      final l$test = test;
      result$data['test'] = l$test;
    }
    if (_$data.containsKey('identifier')) {
      final l$identifier = identifier;
      result$data['identifier'] = l$identifier;
    }
    final l$type = type;
    result$data['type'] = toJson$Enum$PaymentTokenType(l$type);
    return result$data;
  }

  CopyWith$Input$TokenizedPaymentInputV3<Input$TokenizedPaymentInputV3>
      get copyWith => CopyWith$Input$TokenizedPaymentInputV3(
            this,
            (i) => i,
          );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$TokenizedPaymentInputV3) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$paymentAmount = paymentAmount;
    final lOther$paymentAmount = other.paymentAmount;
    if (l$paymentAmount != lOther$paymentAmount) {
      return false;
    }
    final l$idempotencyKey = idempotencyKey;
    final lOther$idempotencyKey = other.idempotencyKey;
    if (l$idempotencyKey != lOther$idempotencyKey) {
      return false;
    }
    final l$billingAddress = billingAddress;
    final lOther$billingAddress = other.billingAddress;
    if (l$billingAddress != lOther$billingAddress) {
      return false;
    }
    final l$paymentData = paymentData;
    final lOther$paymentData = other.paymentData;
    if (l$paymentData != lOther$paymentData) {
      return false;
    }
    final l$test = test;
    final lOther$test = other.test;
    if (_$data.containsKey('test') != other._$data.containsKey('test')) {
      return false;
    }
    if (l$test != lOther$test) {
      return false;
    }
    final l$identifier = identifier;
    final lOther$identifier = other.identifier;
    if (_$data.containsKey('identifier') !=
        other._$data.containsKey('identifier')) {
      return false;
    }
    if (l$identifier != lOther$identifier) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$paymentAmount = paymentAmount;
    final l$idempotencyKey = idempotencyKey;
    final l$billingAddress = billingAddress;
    final l$paymentData = paymentData;
    final l$test = test;
    final l$identifier = identifier;
    final l$type = type;
    return Object.hashAll([
      l$paymentAmount,
      l$idempotencyKey,
      l$billingAddress,
      l$paymentData,
      _$data.containsKey('test') ? l$test : const {},
      _$data.containsKey('identifier') ? l$identifier : const {},
      l$type,
    ]);
  }
}

abstract class CopyWith$Input$TokenizedPaymentInputV3<TRes> {
  factory CopyWith$Input$TokenizedPaymentInputV3(
    Input$TokenizedPaymentInputV3 instance,
    TRes Function(Input$TokenizedPaymentInputV3) then,
  ) = _CopyWithImpl$Input$TokenizedPaymentInputV3;

  factory CopyWith$Input$TokenizedPaymentInputV3.stub(TRes res) =
      _CopyWithStubImpl$Input$TokenizedPaymentInputV3;

  TRes call({
    Input$MoneyInput? paymentAmount,
    String? idempotencyKey,
    Input$MailingAddressInput? billingAddress,
    String? paymentData,
    bool? test,
    String? identifier,
    Enum$PaymentTokenType? type,
  });
  CopyWith$Input$MoneyInput<TRes> get paymentAmount;
  CopyWith$Input$MailingAddressInput<TRes> get billingAddress;
}

class _CopyWithImpl$Input$TokenizedPaymentInputV3<TRes>
    implements CopyWith$Input$TokenizedPaymentInputV3<TRes> {
  _CopyWithImpl$Input$TokenizedPaymentInputV3(
    this._instance,
    this._then,
  );

  final Input$TokenizedPaymentInputV3 _instance;

  final TRes Function(Input$TokenizedPaymentInputV3) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? paymentAmount = _undefined,
    Object? idempotencyKey = _undefined,
    Object? billingAddress = _undefined,
    Object? paymentData = _undefined,
    Object? test = _undefined,
    Object? identifier = _undefined,
    Object? type = _undefined,
  }) =>
      _then(Input$TokenizedPaymentInputV3._({
        ..._instance._$data,
        if (paymentAmount != _undefined && paymentAmount != null)
          'paymentAmount': (paymentAmount as Input$MoneyInput),
        if (idempotencyKey != _undefined && idempotencyKey != null)
          'idempotencyKey': (idempotencyKey as String),
        if (billingAddress != _undefined && billingAddress != null)
          'billingAddress': (billingAddress as Input$MailingAddressInput),
        if (paymentData != _undefined && paymentData != null)
          'paymentData': (paymentData as String),
        if (test != _undefined) 'test': (test as bool?),
        if (identifier != _undefined) 'identifier': (identifier as String?),
        if (type != _undefined && type != null)
          'type': (type as Enum$PaymentTokenType),
      }));

  CopyWith$Input$MoneyInput<TRes> get paymentAmount {
    final local$paymentAmount = _instance.paymentAmount;
    return CopyWith$Input$MoneyInput(
        local$paymentAmount, (e) => call(paymentAmount: e));
  }

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress {
    final local$billingAddress = _instance.billingAddress;
    return CopyWith$Input$MailingAddressInput(
        local$billingAddress, (e) => call(billingAddress: e));
  }
}

class _CopyWithStubImpl$Input$TokenizedPaymentInputV3<TRes>
    implements CopyWith$Input$TokenizedPaymentInputV3<TRes> {
  _CopyWithStubImpl$Input$TokenizedPaymentInputV3(this._res);

  TRes _res;

  call({
    Input$MoneyInput? paymentAmount,
    String? idempotencyKey,
    Input$MailingAddressInput? billingAddress,
    String? paymentData,
    bool? test,
    String? identifier,
    Enum$PaymentTokenType? type,
  }) =>
      _res;

  CopyWith$Input$MoneyInput<TRes> get paymentAmount =>
      CopyWith$Input$MoneyInput.stub(_res);

  CopyWith$Input$MailingAddressInput<TRes> get billingAddress =>
      CopyWith$Input$MailingAddressInput.stub(_res);
}

class Input$VariantOptionFilter {
  factory Input$VariantOptionFilter({
    required String name,
    required String value,
  }) =>
      Input$VariantOptionFilter._({
        r'name': name,
        r'value': value,
      });

  Input$VariantOptionFilter._(this._$data);

  factory Input$VariantOptionFilter.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$value = data['value'];
    result$data['value'] = (l$value as String);
    return Input$VariantOptionFilter._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  String get value => (_$data['value'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    final l$value = value;
    result$data['value'] = l$value;
    return result$data;
  }

  CopyWith$Input$VariantOptionFilter<Input$VariantOptionFilter> get copyWith =>
      CopyWith$Input$VariantOptionFilter(
        this,
        (i) => i,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (!(other is Input$VariantOptionFilter) ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$value = value;
    final lOther$value = other.value;
    if (l$value != lOther$value) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$value = value;
    return Object.hashAll([
      l$name,
      l$value,
    ]);
  }
}

abstract class CopyWith$Input$VariantOptionFilter<TRes> {
  factory CopyWith$Input$VariantOptionFilter(
    Input$VariantOptionFilter instance,
    TRes Function(Input$VariantOptionFilter) then,
  ) = _CopyWithImpl$Input$VariantOptionFilter;

  factory CopyWith$Input$VariantOptionFilter.stub(TRes res) =
      _CopyWithStubImpl$Input$VariantOptionFilter;

  TRes call({
    String? name,
    String? value,
  });
}

class _CopyWithImpl$Input$VariantOptionFilter<TRes>
    implements CopyWith$Input$VariantOptionFilter<TRes> {
  _CopyWithImpl$Input$VariantOptionFilter(
    this._instance,
    this._then,
  );

  final Input$VariantOptionFilter _instance;

  final TRes Function(Input$VariantOptionFilter) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? value = _undefined,
  }) =>
      _then(Input$VariantOptionFilter._({
        ..._instance._$data,
        if (name != _undefined && name != null) 'name': (name as String),
        if (value != _undefined && value != null) 'value': (value as String),
      }));
}

class _CopyWithStubImpl$Input$VariantOptionFilter<TRes>
    implements CopyWith$Input$VariantOptionFilter<TRes> {
  _CopyWithStubImpl$Input$VariantOptionFilter(this._res);

  TRes _res;

  call({
    String? name,
    String? value,
  }) =>
      _res;
}

enum Enum$ArticleSortKeys {
  TITLE,
  BLOG_TITLE,
  AUTHOR,
  UPDATED_AT,
  PUBLISHED_AT,
  ID,
  RELEVANCE,
  $unknown
}

String toJson$Enum$ArticleSortKeys(Enum$ArticleSortKeys e) {
  switch (e) {
    case Enum$ArticleSortKeys.TITLE:
      return r'TITLE';
    case Enum$ArticleSortKeys.BLOG_TITLE:
      return r'BLOG_TITLE';
    case Enum$ArticleSortKeys.AUTHOR:
      return r'AUTHOR';
    case Enum$ArticleSortKeys.UPDATED_AT:
      return r'UPDATED_AT';
    case Enum$ArticleSortKeys.PUBLISHED_AT:
      return r'PUBLISHED_AT';
    case Enum$ArticleSortKeys.ID:
      return r'ID';
    case Enum$ArticleSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$ArticleSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$ArticleSortKeys fromJson$Enum$ArticleSortKeys(String value) {
  switch (value) {
    case r'TITLE':
      return Enum$ArticleSortKeys.TITLE;
    case r'BLOG_TITLE':
      return Enum$ArticleSortKeys.BLOG_TITLE;
    case r'AUTHOR':
      return Enum$ArticleSortKeys.AUTHOR;
    case r'UPDATED_AT':
      return Enum$ArticleSortKeys.UPDATED_AT;
    case r'PUBLISHED_AT':
      return Enum$ArticleSortKeys.PUBLISHED_AT;
    case r'ID':
      return Enum$ArticleSortKeys.ID;
    case r'RELEVANCE':
      return Enum$ArticleSortKeys.RELEVANCE;
    default:
      return Enum$ArticleSortKeys.$unknown;
  }
}

enum Enum$BlogSortKeys { HANDLE, TITLE, ID, RELEVANCE, $unknown }

String toJson$Enum$BlogSortKeys(Enum$BlogSortKeys e) {
  switch (e) {
    case Enum$BlogSortKeys.HANDLE:
      return r'HANDLE';
    case Enum$BlogSortKeys.TITLE:
      return r'TITLE';
    case Enum$BlogSortKeys.ID:
      return r'ID';
    case Enum$BlogSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$BlogSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$BlogSortKeys fromJson$Enum$BlogSortKeys(String value) {
  switch (value) {
    case r'HANDLE':
      return Enum$BlogSortKeys.HANDLE;
    case r'TITLE':
      return Enum$BlogSortKeys.TITLE;
    case r'ID':
      return Enum$BlogSortKeys.ID;
    case r'RELEVANCE':
      return Enum$BlogSortKeys.RELEVANCE;
    default:
      return Enum$BlogSortKeys.$unknown;
  }
}

enum Enum$CardBrand {
  VISA,
  MASTERCARD,
  DISCOVER,
  AMERICAN_EXPRESS,
  DINERS_CLUB,
  JCB,
  $unknown
}

String toJson$Enum$CardBrand(Enum$CardBrand e) {
  switch (e) {
    case Enum$CardBrand.VISA:
      return r'VISA';
    case Enum$CardBrand.MASTERCARD:
      return r'MASTERCARD';
    case Enum$CardBrand.DISCOVER:
      return r'DISCOVER';
    case Enum$CardBrand.AMERICAN_EXPRESS:
      return r'AMERICAN_EXPRESS';
    case Enum$CardBrand.DINERS_CLUB:
      return r'DINERS_CLUB';
    case Enum$CardBrand.JCB:
      return r'JCB';
    case Enum$CardBrand.$unknown:
      return r'$unknown';
  }
}

Enum$CardBrand fromJson$Enum$CardBrand(String value) {
  switch (value) {
    case r'VISA':
      return Enum$CardBrand.VISA;
    case r'MASTERCARD':
      return Enum$CardBrand.MASTERCARD;
    case r'DISCOVER':
      return Enum$CardBrand.DISCOVER;
    case r'AMERICAN_EXPRESS':
      return Enum$CardBrand.AMERICAN_EXPRESS;
    case r'DINERS_CLUB':
      return Enum$CardBrand.DINERS_CLUB;
    case r'JCB':
      return Enum$CardBrand.JCB;
    default:
      return Enum$CardBrand.$unknown;
  }
}

enum Enum$CartCardSource { SAVED_CREDIT_CARD, $unknown }

String toJson$Enum$CartCardSource(Enum$CartCardSource e) {
  switch (e) {
    case Enum$CartCardSource.SAVED_CREDIT_CARD:
      return r'SAVED_CREDIT_CARD';
    case Enum$CartCardSource.$unknown:
      return r'$unknown';
  }
}

Enum$CartCardSource fromJson$Enum$CartCardSource(String value) {
  switch (value) {
    case r'SAVED_CREDIT_CARD':
      return Enum$CartCardSource.SAVED_CREDIT_CARD;
    default:
      return Enum$CartCardSource.$unknown;
  }
}

enum Enum$CartErrorCode {
  INVALID,
  LESS_THAN,
  INVALID_MERCHANDISE_LINE,
  MISSING_DISCOUNT_CODE,
  MISSING_NOTE,
  INVALID_DELIVERY_GROUP,
  INVALID_DELIVERY_OPTION,
  INVALID_PAYMENT,
  PAYMENT_METHOD_NOT_SUPPORTED,
  INVALID_PAYMENT_EMPTY_CART,
  VALIDATION_CUSTOM,
  INVALID_METAFIELDS,
  $unknown
}

String toJson$Enum$CartErrorCode(Enum$CartErrorCode e) {
  switch (e) {
    case Enum$CartErrorCode.INVALID:
      return r'INVALID';
    case Enum$CartErrorCode.LESS_THAN:
      return r'LESS_THAN';
    case Enum$CartErrorCode.INVALID_MERCHANDISE_LINE:
      return r'INVALID_MERCHANDISE_LINE';
    case Enum$CartErrorCode.MISSING_DISCOUNT_CODE:
      return r'MISSING_DISCOUNT_CODE';
    case Enum$CartErrorCode.MISSING_NOTE:
      return r'MISSING_NOTE';
    case Enum$CartErrorCode.INVALID_DELIVERY_GROUP:
      return r'INVALID_DELIVERY_GROUP';
    case Enum$CartErrorCode.INVALID_DELIVERY_OPTION:
      return r'INVALID_DELIVERY_OPTION';
    case Enum$CartErrorCode.INVALID_PAYMENT:
      return r'INVALID_PAYMENT';
    case Enum$CartErrorCode.PAYMENT_METHOD_NOT_SUPPORTED:
      return r'PAYMENT_METHOD_NOT_SUPPORTED';
    case Enum$CartErrorCode.INVALID_PAYMENT_EMPTY_CART:
      return r'INVALID_PAYMENT_EMPTY_CART';
    case Enum$CartErrorCode.VALIDATION_CUSTOM:
      return r'VALIDATION_CUSTOM';
    case Enum$CartErrorCode.INVALID_METAFIELDS:
      return r'INVALID_METAFIELDS';
    case Enum$CartErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$CartErrorCode fromJson$Enum$CartErrorCode(String value) {
  switch (value) {
    case r'INVALID':
      return Enum$CartErrorCode.INVALID;
    case r'LESS_THAN':
      return Enum$CartErrorCode.LESS_THAN;
    case r'INVALID_MERCHANDISE_LINE':
      return Enum$CartErrorCode.INVALID_MERCHANDISE_LINE;
    case r'MISSING_DISCOUNT_CODE':
      return Enum$CartErrorCode.MISSING_DISCOUNT_CODE;
    case r'MISSING_NOTE':
      return Enum$CartErrorCode.MISSING_NOTE;
    case r'INVALID_DELIVERY_GROUP':
      return Enum$CartErrorCode.INVALID_DELIVERY_GROUP;
    case r'INVALID_DELIVERY_OPTION':
      return Enum$CartErrorCode.INVALID_DELIVERY_OPTION;
    case r'INVALID_PAYMENT':
      return Enum$CartErrorCode.INVALID_PAYMENT;
    case r'PAYMENT_METHOD_NOT_SUPPORTED':
      return Enum$CartErrorCode.PAYMENT_METHOD_NOT_SUPPORTED;
    case r'INVALID_PAYMENT_EMPTY_CART':
      return Enum$CartErrorCode.INVALID_PAYMENT_EMPTY_CART;
    case r'VALIDATION_CUSTOM':
      return Enum$CartErrorCode.VALIDATION_CUSTOM;
    case r'INVALID_METAFIELDS':
      return Enum$CartErrorCode.INVALID_METAFIELDS;
    default:
      return Enum$CartErrorCode.$unknown;
  }
}

enum Enum$CheckoutErrorCode {
  BLANK,
  INVALID,
  TOO_LONG,
  PRESENT,
  LESS_THAN,
  GREATER_THAN_OR_EQUAL_TO,
  LESS_THAN_OR_EQUAL_TO,
  ALREADY_COMPLETED,
  LOCKED,
  NOT_SUPPORTED,
  BAD_DOMAIN,
  INVALID_FOR_COUNTRY,
  INVALID_FOR_COUNTRY_AND_PROVINCE,
  INVALID_STATE_IN_COUNTRY,
  INVALID_PROVINCE_IN_COUNTRY,
  INVALID_REGION_IN_COUNTRY,
  SHIPPING_RATE_EXPIRED,
  GIFT_CARD_UNUSABLE,
  GIFT_CARD_DISABLED,
  GIFT_CARD_CODE_INVALID,
  GIFT_CARD_ALREADY_APPLIED,
  GIFT_CARD_CURRENCY_MISMATCH,
  GIFT_CARD_EXPIRED,
  GIFT_CARD_DEPLETED,
  GIFT_CARD_NOT_FOUND,
  CART_DOES_NOT_MEET_DISCOUNT_REQUIREMENTS_NOTICE,
  DISCOUNT_EXPIRED,
  DISCOUNT_DISABLED,
  DISCOUNT_LIMIT_REACHED,
  HIGHER_VALUE_DISCOUNT_APPLIED,
  MAXIMUM_DISCOUNT_CODE_LIMIT_REACHED,
  DISCOUNT_NOT_FOUND,
  CUSTOMER_ALREADY_USED_ONCE_PER_CUSTOMER_DISCOUNT_NOTICE,
  DISCOUNT_CODE_APPLICATION_FAILED,
  EMPTY,
  NOT_ENOUGH_IN_STOCK,
  MISSING_PAYMENT_INPUT,
  TOTAL_PRICE_MISMATCH,
  LINE_ITEM_NOT_FOUND,
  UNABLE_TO_APPLY,
  DISCOUNT_ALREADY_APPLIED,
  THROTTLED_DURING_CHECKOUT,
  EXPIRED_QUEUE_TOKEN,
  INVALID_QUEUE_TOKEN,
  INVALID_COUNTRY_AND_CURRENCY,
  PRODUCT_NOT_AVAILABLE,
  $unknown
}

String toJson$Enum$CheckoutErrorCode(Enum$CheckoutErrorCode e) {
  switch (e) {
    case Enum$CheckoutErrorCode.BLANK:
      return r'BLANK';
    case Enum$CheckoutErrorCode.INVALID:
      return r'INVALID';
    case Enum$CheckoutErrorCode.TOO_LONG:
      return r'TOO_LONG';
    case Enum$CheckoutErrorCode.PRESENT:
      return r'PRESENT';
    case Enum$CheckoutErrorCode.LESS_THAN:
      return r'LESS_THAN';
    case Enum$CheckoutErrorCode.GREATER_THAN_OR_EQUAL_TO:
      return r'GREATER_THAN_OR_EQUAL_TO';
    case Enum$CheckoutErrorCode.LESS_THAN_OR_EQUAL_TO:
      return r'LESS_THAN_OR_EQUAL_TO';
    case Enum$CheckoutErrorCode.ALREADY_COMPLETED:
      return r'ALREADY_COMPLETED';
    case Enum$CheckoutErrorCode.LOCKED:
      return r'LOCKED';
    case Enum$CheckoutErrorCode.NOT_SUPPORTED:
      return r'NOT_SUPPORTED';
    case Enum$CheckoutErrorCode.BAD_DOMAIN:
      return r'BAD_DOMAIN';
    case Enum$CheckoutErrorCode.INVALID_FOR_COUNTRY:
      return r'INVALID_FOR_COUNTRY';
    case Enum$CheckoutErrorCode.INVALID_FOR_COUNTRY_AND_PROVINCE:
      return r'INVALID_FOR_COUNTRY_AND_PROVINCE';
    case Enum$CheckoutErrorCode.INVALID_STATE_IN_COUNTRY:
      return r'INVALID_STATE_IN_COUNTRY';
    case Enum$CheckoutErrorCode.INVALID_PROVINCE_IN_COUNTRY:
      return r'INVALID_PROVINCE_IN_COUNTRY';
    case Enum$CheckoutErrorCode.INVALID_REGION_IN_COUNTRY:
      return r'INVALID_REGION_IN_COUNTRY';
    case Enum$CheckoutErrorCode.SHIPPING_RATE_EXPIRED:
      return r'SHIPPING_RATE_EXPIRED';
    case Enum$CheckoutErrorCode.GIFT_CARD_UNUSABLE:
      return r'GIFT_CARD_UNUSABLE';
    case Enum$CheckoutErrorCode.GIFT_CARD_DISABLED:
      return r'GIFT_CARD_DISABLED';
    case Enum$CheckoutErrorCode.GIFT_CARD_CODE_INVALID:
      return r'GIFT_CARD_CODE_INVALID';
    case Enum$CheckoutErrorCode.GIFT_CARD_ALREADY_APPLIED:
      return r'GIFT_CARD_ALREADY_APPLIED';
    case Enum$CheckoutErrorCode.GIFT_CARD_CURRENCY_MISMATCH:
      return r'GIFT_CARD_CURRENCY_MISMATCH';
    case Enum$CheckoutErrorCode.GIFT_CARD_EXPIRED:
      return r'GIFT_CARD_EXPIRED';
    case Enum$CheckoutErrorCode.GIFT_CARD_DEPLETED:
      return r'GIFT_CARD_DEPLETED';
    case Enum$CheckoutErrorCode.GIFT_CARD_NOT_FOUND:
      return r'GIFT_CARD_NOT_FOUND';
    case Enum$CheckoutErrorCode.CART_DOES_NOT_MEET_DISCOUNT_REQUIREMENTS_NOTICE:
      return r'CART_DOES_NOT_MEET_DISCOUNT_REQUIREMENTS_NOTICE';
    case Enum$CheckoutErrorCode.DISCOUNT_EXPIRED:
      return r'DISCOUNT_EXPIRED';
    case Enum$CheckoutErrorCode.DISCOUNT_DISABLED:
      return r'DISCOUNT_DISABLED';
    case Enum$CheckoutErrorCode.DISCOUNT_LIMIT_REACHED:
      return r'DISCOUNT_LIMIT_REACHED';
    case Enum$CheckoutErrorCode.HIGHER_VALUE_DISCOUNT_APPLIED:
      return r'HIGHER_VALUE_DISCOUNT_APPLIED';
    case Enum$CheckoutErrorCode.MAXIMUM_DISCOUNT_CODE_LIMIT_REACHED:
      return r'MAXIMUM_DISCOUNT_CODE_LIMIT_REACHED';
    case Enum$CheckoutErrorCode.DISCOUNT_NOT_FOUND:
      return r'DISCOUNT_NOT_FOUND';
    case Enum$CheckoutErrorCode
          .CUSTOMER_ALREADY_USED_ONCE_PER_CUSTOMER_DISCOUNT_NOTICE:
      return r'CUSTOMER_ALREADY_USED_ONCE_PER_CUSTOMER_DISCOUNT_NOTICE';
    case Enum$CheckoutErrorCode.DISCOUNT_CODE_APPLICATION_FAILED:
      return r'DISCOUNT_CODE_APPLICATION_FAILED';
    case Enum$CheckoutErrorCode.EMPTY:
      return r'EMPTY';
    case Enum$CheckoutErrorCode.NOT_ENOUGH_IN_STOCK:
      return r'NOT_ENOUGH_IN_STOCK';
    case Enum$CheckoutErrorCode.MISSING_PAYMENT_INPUT:
      return r'MISSING_PAYMENT_INPUT';
    case Enum$CheckoutErrorCode.TOTAL_PRICE_MISMATCH:
      return r'TOTAL_PRICE_MISMATCH';
    case Enum$CheckoutErrorCode.LINE_ITEM_NOT_FOUND:
      return r'LINE_ITEM_NOT_FOUND';
    case Enum$CheckoutErrorCode.UNABLE_TO_APPLY:
      return r'UNABLE_TO_APPLY';
    case Enum$CheckoutErrorCode.DISCOUNT_ALREADY_APPLIED:
      return r'DISCOUNT_ALREADY_APPLIED';
    case Enum$CheckoutErrorCode.THROTTLED_DURING_CHECKOUT:
      return r'THROTTLED_DURING_CHECKOUT';
    case Enum$CheckoutErrorCode.EXPIRED_QUEUE_TOKEN:
      return r'EXPIRED_QUEUE_TOKEN';
    case Enum$CheckoutErrorCode.INVALID_QUEUE_TOKEN:
      return r'INVALID_QUEUE_TOKEN';
    case Enum$CheckoutErrorCode.INVALID_COUNTRY_AND_CURRENCY:
      return r'INVALID_COUNTRY_AND_CURRENCY';
    case Enum$CheckoutErrorCode.PRODUCT_NOT_AVAILABLE:
      return r'PRODUCT_NOT_AVAILABLE';
    case Enum$CheckoutErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$CheckoutErrorCode fromJson$Enum$CheckoutErrorCode(String value) {
  switch (value) {
    case r'BLANK':
      return Enum$CheckoutErrorCode.BLANK;
    case r'INVALID':
      return Enum$CheckoutErrorCode.INVALID;
    case r'TOO_LONG':
      return Enum$CheckoutErrorCode.TOO_LONG;
    case r'PRESENT':
      return Enum$CheckoutErrorCode.PRESENT;
    case r'LESS_THAN':
      return Enum$CheckoutErrorCode.LESS_THAN;
    case r'GREATER_THAN_OR_EQUAL_TO':
      return Enum$CheckoutErrorCode.GREATER_THAN_OR_EQUAL_TO;
    case r'LESS_THAN_OR_EQUAL_TO':
      return Enum$CheckoutErrorCode.LESS_THAN_OR_EQUAL_TO;
    case r'ALREADY_COMPLETED':
      return Enum$CheckoutErrorCode.ALREADY_COMPLETED;
    case r'LOCKED':
      return Enum$CheckoutErrorCode.LOCKED;
    case r'NOT_SUPPORTED':
      return Enum$CheckoutErrorCode.NOT_SUPPORTED;
    case r'BAD_DOMAIN':
      return Enum$CheckoutErrorCode.BAD_DOMAIN;
    case r'INVALID_FOR_COUNTRY':
      return Enum$CheckoutErrorCode.INVALID_FOR_COUNTRY;
    case r'INVALID_FOR_COUNTRY_AND_PROVINCE':
      return Enum$CheckoutErrorCode.INVALID_FOR_COUNTRY_AND_PROVINCE;
    case r'INVALID_STATE_IN_COUNTRY':
      return Enum$CheckoutErrorCode.INVALID_STATE_IN_COUNTRY;
    case r'INVALID_PROVINCE_IN_COUNTRY':
      return Enum$CheckoutErrorCode.INVALID_PROVINCE_IN_COUNTRY;
    case r'INVALID_REGION_IN_COUNTRY':
      return Enum$CheckoutErrorCode.INVALID_REGION_IN_COUNTRY;
    case r'SHIPPING_RATE_EXPIRED':
      return Enum$CheckoutErrorCode.SHIPPING_RATE_EXPIRED;
    case r'GIFT_CARD_UNUSABLE':
      return Enum$CheckoutErrorCode.GIFT_CARD_UNUSABLE;
    case r'GIFT_CARD_DISABLED':
      return Enum$CheckoutErrorCode.GIFT_CARD_DISABLED;
    case r'GIFT_CARD_CODE_INVALID':
      return Enum$CheckoutErrorCode.GIFT_CARD_CODE_INVALID;
    case r'GIFT_CARD_ALREADY_APPLIED':
      return Enum$CheckoutErrorCode.GIFT_CARD_ALREADY_APPLIED;
    case r'GIFT_CARD_CURRENCY_MISMATCH':
      return Enum$CheckoutErrorCode.GIFT_CARD_CURRENCY_MISMATCH;
    case r'GIFT_CARD_EXPIRED':
      return Enum$CheckoutErrorCode.GIFT_CARD_EXPIRED;
    case r'GIFT_CARD_DEPLETED':
      return Enum$CheckoutErrorCode.GIFT_CARD_DEPLETED;
    case r'GIFT_CARD_NOT_FOUND':
      return Enum$CheckoutErrorCode.GIFT_CARD_NOT_FOUND;
    case r'CART_DOES_NOT_MEET_DISCOUNT_REQUIREMENTS_NOTICE':
      return Enum$CheckoutErrorCode
          .CART_DOES_NOT_MEET_DISCOUNT_REQUIREMENTS_NOTICE;
    case r'DISCOUNT_EXPIRED':
      return Enum$CheckoutErrorCode.DISCOUNT_EXPIRED;
    case r'DISCOUNT_DISABLED':
      return Enum$CheckoutErrorCode.DISCOUNT_DISABLED;
    case r'DISCOUNT_LIMIT_REACHED':
      return Enum$CheckoutErrorCode.DISCOUNT_LIMIT_REACHED;
    case r'HIGHER_VALUE_DISCOUNT_APPLIED':
      return Enum$CheckoutErrorCode.HIGHER_VALUE_DISCOUNT_APPLIED;
    case r'MAXIMUM_DISCOUNT_CODE_LIMIT_REACHED':
      return Enum$CheckoutErrorCode.MAXIMUM_DISCOUNT_CODE_LIMIT_REACHED;
    case r'DISCOUNT_NOT_FOUND':
      return Enum$CheckoutErrorCode.DISCOUNT_NOT_FOUND;
    case r'CUSTOMER_ALREADY_USED_ONCE_PER_CUSTOMER_DISCOUNT_NOTICE':
      return Enum$CheckoutErrorCode
          .CUSTOMER_ALREADY_USED_ONCE_PER_CUSTOMER_DISCOUNT_NOTICE;
    case r'DISCOUNT_CODE_APPLICATION_FAILED':
      return Enum$CheckoutErrorCode.DISCOUNT_CODE_APPLICATION_FAILED;
    case r'EMPTY':
      return Enum$CheckoutErrorCode.EMPTY;
    case r'NOT_ENOUGH_IN_STOCK':
      return Enum$CheckoutErrorCode.NOT_ENOUGH_IN_STOCK;
    case r'MISSING_PAYMENT_INPUT':
      return Enum$CheckoutErrorCode.MISSING_PAYMENT_INPUT;
    case r'TOTAL_PRICE_MISMATCH':
      return Enum$CheckoutErrorCode.TOTAL_PRICE_MISMATCH;
    case r'LINE_ITEM_NOT_FOUND':
      return Enum$CheckoutErrorCode.LINE_ITEM_NOT_FOUND;
    case r'UNABLE_TO_APPLY':
      return Enum$CheckoutErrorCode.UNABLE_TO_APPLY;
    case r'DISCOUNT_ALREADY_APPLIED':
      return Enum$CheckoutErrorCode.DISCOUNT_ALREADY_APPLIED;
    case r'THROTTLED_DURING_CHECKOUT':
      return Enum$CheckoutErrorCode.THROTTLED_DURING_CHECKOUT;
    case r'EXPIRED_QUEUE_TOKEN':
      return Enum$CheckoutErrorCode.EXPIRED_QUEUE_TOKEN;
    case r'INVALID_QUEUE_TOKEN':
      return Enum$CheckoutErrorCode.INVALID_QUEUE_TOKEN;
    case r'INVALID_COUNTRY_AND_CURRENCY':
      return Enum$CheckoutErrorCode.INVALID_COUNTRY_AND_CURRENCY;
    case r'PRODUCT_NOT_AVAILABLE':
      return Enum$CheckoutErrorCode.PRODUCT_NOT_AVAILABLE;
    default:
      return Enum$CheckoutErrorCode.$unknown;
  }
}

enum Enum$CollectionSortKeys { TITLE, UPDATED_AT, ID, RELEVANCE, $unknown }

String toJson$Enum$CollectionSortKeys(Enum$CollectionSortKeys e) {
  switch (e) {
    case Enum$CollectionSortKeys.TITLE:
      return r'TITLE';
    case Enum$CollectionSortKeys.UPDATED_AT:
      return r'UPDATED_AT';
    case Enum$CollectionSortKeys.ID:
      return r'ID';
    case Enum$CollectionSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$CollectionSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$CollectionSortKeys fromJson$Enum$CollectionSortKeys(String value) {
  switch (value) {
    case r'TITLE':
      return Enum$CollectionSortKeys.TITLE;
    case r'UPDATED_AT':
      return Enum$CollectionSortKeys.UPDATED_AT;
    case r'ID':
      return Enum$CollectionSortKeys.ID;
    case r'RELEVANCE':
      return Enum$CollectionSortKeys.RELEVANCE;
    default:
      return Enum$CollectionSortKeys.$unknown;
  }
}

enum Enum$CompletionErrorCode {
  ERROR,
  INVENTORY_RESERVATION_ERROR,
  PAYMENT_ERROR,
  PAYMENT_TRANSIENT_ERROR,
  PAYMENT_AMOUNT_TOO_SMALL,
  PAYMENT_GATEWAY_NOT_ENABLED_ERROR,
  PAYMENT_INSUFFICIENT_FUNDS,
  PAYMENT_INVALID_PAYMENT_METHOD,
  PAYMENT_INVALID_CURRENCY,
  PAYMENT_INVALID_CREDIT_CARD,
  PAYMENT_INVALID_BILLING_ADDRESS,
  PAYMENT_CARD_DECLINED,
  PAYMENT_CALL_ISSUER,
  $unknown
}

String toJson$Enum$CompletionErrorCode(Enum$CompletionErrorCode e) {
  switch (e) {
    case Enum$CompletionErrorCode.ERROR:
      return r'ERROR';
    case Enum$CompletionErrorCode.INVENTORY_RESERVATION_ERROR:
      return r'INVENTORY_RESERVATION_ERROR';
    case Enum$CompletionErrorCode.PAYMENT_ERROR:
      return r'PAYMENT_ERROR';
    case Enum$CompletionErrorCode.PAYMENT_TRANSIENT_ERROR:
      return r'PAYMENT_TRANSIENT_ERROR';
    case Enum$CompletionErrorCode.PAYMENT_AMOUNT_TOO_SMALL:
      return r'PAYMENT_AMOUNT_TOO_SMALL';
    case Enum$CompletionErrorCode.PAYMENT_GATEWAY_NOT_ENABLED_ERROR:
      return r'PAYMENT_GATEWAY_NOT_ENABLED_ERROR';
    case Enum$CompletionErrorCode.PAYMENT_INSUFFICIENT_FUNDS:
      return r'PAYMENT_INSUFFICIENT_FUNDS';
    case Enum$CompletionErrorCode.PAYMENT_INVALID_PAYMENT_METHOD:
      return r'PAYMENT_INVALID_PAYMENT_METHOD';
    case Enum$CompletionErrorCode.PAYMENT_INVALID_CURRENCY:
      return r'PAYMENT_INVALID_CURRENCY';
    case Enum$CompletionErrorCode.PAYMENT_INVALID_CREDIT_CARD:
      return r'PAYMENT_INVALID_CREDIT_CARD';
    case Enum$CompletionErrorCode.PAYMENT_INVALID_BILLING_ADDRESS:
      return r'PAYMENT_INVALID_BILLING_ADDRESS';
    case Enum$CompletionErrorCode.PAYMENT_CARD_DECLINED:
      return r'PAYMENT_CARD_DECLINED';
    case Enum$CompletionErrorCode.PAYMENT_CALL_ISSUER:
      return r'PAYMENT_CALL_ISSUER';
    case Enum$CompletionErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$CompletionErrorCode fromJson$Enum$CompletionErrorCode(String value) {
  switch (value) {
    case r'ERROR':
      return Enum$CompletionErrorCode.ERROR;
    case r'INVENTORY_RESERVATION_ERROR':
      return Enum$CompletionErrorCode.INVENTORY_RESERVATION_ERROR;
    case r'PAYMENT_ERROR':
      return Enum$CompletionErrorCode.PAYMENT_ERROR;
    case r'PAYMENT_TRANSIENT_ERROR':
      return Enum$CompletionErrorCode.PAYMENT_TRANSIENT_ERROR;
    case r'PAYMENT_AMOUNT_TOO_SMALL':
      return Enum$CompletionErrorCode.PAYMENT_AMOUNT_TOO_SMALL;
    case r'PAYMENT_GATEWAY_NOT_ENABLED_ERROR':
      return Enum$CompletionErrorCode.PAYMENT_GATEWAY_NOT_ENABLED_ERROR;
    case r'PAYMENT_INSUFFICIENT_FUNDS':
      return Enum$CompletionErrorCode.PAYMENT_INSUFFICIENT_FUNDS;
    case r'PAYMENT_INVALID_PAYMENT_METHOD':
      return Enum$CompletionErrorCode.PAYMENT_INVALID_PAYMENT_METHOD;
    case r'PAYMENT_INVALID_CURRENCY':
      return Enum$CompletionErrorCode.PAYMENT_INVALID_CURRENCY;
    case r'PAYMENT_INVALID_CREDIT_CARD':
      return Enum$CompletionErrorCode.PAYMENT_INVALID_CREDIT_CARD;
    case r'PAYMENT_INVALID_BILLING_ADDRESS':
      return Enum$CompletionErrorCode.PAYMENT_INVALID_BILLING_ADDRESS;
    case r'PAYMENT_CARD_DECLINED':
      return Enum$CompletionErrorCode.PAYMENT_CARD_DECLINED;
    case r'PAYMENT_CALL_ISSUER':
      return Enum$CompletionErrorCode.PAYMENT_CALL_ISSUER;
    default:
      return Enum$CompletionErrorCode.$unknown;
  }
}

enum Enum$CountryCode {
  AF,
  AX,
  AL,
  DZ,
  AD,
  AO,
  AI,
  AG,
  AR,
  AM,
  AW,
  AC,
  AU,
  AT,
  AZ,
  BS,
  BH,
  BD,
  BB,
  BY,
  BE,
  BZ,
  BJ,
  BM,
  BT,
  BO,
  BA,
  BW,
  BV,
  BR,
  IO,
  BN,
  BG,
  BF,
  BI,
  KH,
  CA,
  CV,
  BQ,
  KY,
  CF,
  TD,
  CL,
  CN,
  CX,
  CC,
  CO,
  KM,
  CG,
  CD,
  CK,
  CR,
  HR,
  CU,
  CW,
  CY,
  CZ,
  CI,
  DK,
  DJ,
  DM,
  DO,
  EC,
  EG,
  SV,
  GQ,
  ER,
  EE,
  SZ,
  ET,
  FK,
  FO,
  FJ,
  FI,
  FR,
  GF,
  PF,
  TF,
  GA,
  GM,
  GE,
  DE,
  GH,
  GI,
  GR,
  GL,
  GD,
  GP,
  GT,
  GG,
  GN,
  GW,
  GY,
  HT,
  HM,
  VA,
  HN,
  HK,
  HU,
  IS,
  IN,
  ID,
  IR,
  IQ,
  IE,
  IM,
  IL,
  IT,
  JM,
  JP,
  JE,
  JO,
  KZ,
  KE,
  KI,
  KP,
  XK,
  KW,
  KG,
  LA,
  LV,
  LB,
  LS,
  LR,
  LY,
  LI,
  LT,
  LU,
  MO,
  MG,
  MW,
  MY,
  MV,
  ML,
  MT,
  MQ,
  MR,
  MU,
  YT,
  MX,
  MD,
  MC,
  MN,
  ME,
  MS,
  MA,
  MZ,
  MM,
  NA,
  NR,
  NP,
  NL,
  AN,
  NC,
  NZ,
  NI,
  NE,
  NG,
  NU,
  NF,
  MK,
  NO,
  OM,
  PK,
  PS,
  PA,
  PG,
  PY,
  PE,
  PH,
  PN,
  PL,
  PT,
  QA,
  CM,
  RE,
  RO,
  RU,
  RW,
  BL,
  SH,
  KN,
  LC,
  MF,
  PM,
  WS,
  SM,
  ST,
  SA,
  SN,
  RS,
  SC,
  SL,
  SG,
  SX,
  SK,
  SI,
  SB,
  SO,
  ZA,
  GS,
  KR,
  SS,
  ES,
  LK,
  VC,
  SD,
  SR,
  SJ,
  SE,
  CH,
  SY,
  TW,
  TJ,
  TZ,
  TH,
  TL,
  TG,
  TK,
  TO,
  TT,
  TA,
  TN,
  TR,
  TM,
  TC,
  TV,
  UG,
  UA,
  AE,
  GB,
  US,
  UM,
  UY,
  UZ,
  VU,
  VE,
  VN,
  VG,
  WF,
  EH,
  YE,
  ZM,
  ZW,
  ZZ,
  $unknown
}

String toJson$Enum$CountryCode(Enum$CountryCode e) {
  switch (e) {
    case Enum$CountryCode.AF:
      return r'AF';
    case Enum$CountryCode.AX:
      return r'AX';
    case Enum$CountryCode.AL:
      return r'AL';
    case Enum$CountryCode.DZ:
      return r'DZ';
    case Enum$CountryCode.AD:
      return r'AD';
    case Enum$CountryCode.AO:
      return r'AO';
    case Enum$CountryCode.AI:
      return r'AI';
    case Enum$CountryCode.AG:
      return r'AG';
    case Enum$CountryCode.AR:
      return r'AR';
    case Enum$CountryCode.AM:
      return r'AM';
    case Enum$CountryCode.AW:
      return r'AW';
    case Enum$CountryCode.AC:
      return r'AC';
    case Enum$CountryCode.AU:
      return r'AU';
    case Enum$CountryCode.AT:
      return r'AT';
    case Enum$CountryCode.AZ:
      return r'AZ';
    case Enum$CountryCode.BS:
      return r'BS';
    case Enum$CountryCode.BH:
      return r'BH';
    case Enum$CountryCode.BD:
      return r'BD';
    case Enum$CountryCode.BB:
      return r'BB';
    case Enum$CountryCode.BY:
      return r'BY';
    case Enum$CountryCode.BE:
      return r'BE';
    case Enum$CountryCode.BZ:
      return r'BZ';
    case Enum$CountryCode.BJ:
      return r'BJ';
    case Enum$CountryCode.BM:
      return r'BM';
    case Enum$CountryCode.BT:
      return r'BT';
    case Enum$CountryCode.BO:
      return r'BO';
    case Enum$CountryCode.BA:
      return r'BA';
    case Enum$CountryCode.BW:
      return r'BW';
    case Enum$CountryCode.BV:
      return r'BV';
    case Enum$CountryCode.BR:
      return r'BR';
    case Enum$CountryCode.IO:
      return r'IO';
    case Enum$CountryCode.BN:
      return r'BN';
    case Enum$CountryCode.BG:
      return r'BG';
    case Enum$CountryCode.BF:
      return r'BF';
    case Enum$CountryCode.BI:
      return r'BI';
    case Enum$CountryCode.KH:
      return r'KH';
    case Enum$CountryCode.CA:
      return r'CA';
    case Enum$CountryCode.CV:
      return r'CV';
    case Enum$CountryCode.BQ:
      return r'BQ';
    case Enum$CountryCode.KY:
      return r'KY';
    case Enum$CountryCode.CF:
      return r'CF';
    case Enum$CountryCode.TD:
      return r'TD';
    case Enum$CountryCode.CL:
      return r'CL';
    case Enum$CountryCode.CN:
      return r'CN';
    case Enum$CountryCode.CX:
      return r'CX';
    case Enum$CountryCode.CC:
      return r'CC';
    case Enum$CountryCode.CO:
      return r'CO';
    case Enum$CountryCode.KM:
      return r'KM';
    case Enum$CountryCode.CG:
      return r'CG';
    case Enum$CountryCode.CD:
      return r'CD';
    case Enum$CountryCode.CK:
      return r'CK';
    case Enum$CountryCode.CR:
      return r'CR';
    case Enum$CountryCode.HR:
      return r'HR';
    case Enum$CountryCode.CU:
      return r'CU';
    case Enum$CountryCode.CW:
      return r'CW';
    case Enum$CountryCode.CY:
      return r'CY';
    case Enum$CountryCode.CZ:
      return r'CZ';
    case Enum$CountryCode.CI:
      return r'CI';
    case Enum$CountryCode.DK:
      return r'DK';
    case Enum$CountryCode.DJ:
      return r'DJ';
    case Enum$CountryCode.DM:
      return r'DM';
    case Enum$CountryCode.DO:
      return r'DO';
    case Enum$CountryCode.EC:
      return r'EC';
    case Enum$CountryCode.EG:
      return r'EG';
    case Enum$CountryCode.SV:
      return r'SV';
    case Enum$CountryCode.GQ:
      return r'GQ';
    case Enum$CountryCode.ER:
      return r'ER';
    case Enum$CountryCode.EE:
      return r'EE';
    case Enum$CountryCode.SZ:
      return r'SZ';
    case Enum$CountryCode.ET:
      return r'ET';
    case Enum$CountryCode.FK:
      return r'FK';
    case Enum$CountryCode.FO:
      return r'FO';
    case Enum$CountryCode.FJ:
      return r'FJ';
    case Enum$CountryCode.FI:
      return r'FI';
    case Enum$CountryCode.FR:
      return r'FR';
    case Enum$CountryCode.GF:
      return r'GF';
    case Enum$CountryCode.PF:
      return r'PF';
    case Enum$CountryCode.TF:
      return r'TF';
    case Enum$CountryCode.GA:
      return r'GA';
    case Enum$CountryCode.GM:
      return r'GM';
    case Enum$CountryCode.GE:
      return r'GE';
    case Enum$CountryCode.DE:
      return r'DE';
    case Enum$CountryCode.GH:
      return r'GH';
    case Enum$CountryCode.GI:
      return r'GI';
    case Enum$CountryCode.GR:
      return r'GR';
    case Enum$CountryCode.GL:
      return r'GL';
    case Enum$CountryCode.GD:
      return r'GD';
    case Enum$CountryCode.GP:
      return r'GP';
    case Enum$CountryCode.GT:
      return r'GT';
    case Enum$CountryCode.GG:
      return r'GG';
    case Enum$CountryCode.GN:
      return r'GN';
    case Enum$CountryCode.GW:
      return r'GW';
    case Enum$CountryCode.GY:
      return r'GY';
    case Enum$CountryCode.HT:
      return r'HT';
    case Enum$CountryCode.HM:
      return r'HM';
    case Enum$CountryCode.VA:
      return r'VA';
    case Enum$CountryCode.HN:
      return r'HN';
    case Enum$CountryCode.HK:
      return r'HK';
    case Enum$CountryCode.HU:
      return r'HU';
    case Enum$CountryCode.IS:
      return r'IS';
    case Enum$CountryCode.IN:
      return r'IN';
    case Enum$CountryCode.ID:
      return r'ID';
    case Enum$CountryCode.IR:
      return r'IR';
    case Enum$CountryCode.IQ:
      return r'IQ';
    case Enum$CountryCode.IE:
      return r'IE';
    case Enum$CountryCode.IM:
      return r'IM';
    case Enum$CountryCode.IL:
      return r'IL';
    case Enum$CountryCode.IT:
      return r'IT';
    case Enum$CountryCode.JM:
      return r'JM';
    case Enum$CountryCode.JP:
      return r'JP';
    case Enum$CountryCode.JE:
      return r'JE';
    case Enum$CountryCode.JO:
      return r'JO';
    case Enum$CountryCode.KZ:
      return r'KZ';
    case Enum$CountryCode.KE:
      return r'KE';
    case Enum$CountryCode.KI:
      return r'KI';
    case Enum$CountryCode.KP:
      return r'KP';
    case Enum$CountryCode.XK:
      return r'XK';
    case Enum$CountryCode.KW:
      return r'KW';
    case Enum$CountryCode.KG:
      return r'KG';
    case Enum$CountryCode.LA:
      return r'LA';
    case Enum$CountryCode.LV:
      return r'LV';
    case Enum$CountryCode.LB:
      return r'LB';
    case Enum$CountryCode.LS:
      return r'LS';
    case Enum$CountryCode.LR:
      return r'LR';
    case Enum$CountryCode.LY:
      return r'LY';
    case Enum$CountryCode.LI:
      return r'LI';
    case Enum$CountryCode.LT:
      return r'LT';
    case Enum$CountryCode.LU:
      return r'LU';
    case Enum$CountryCode.MO:
      return r'MO';
    case Enum$CountryCode.MG:
      return r'MG';
    case Enum$CountryCode.MW:
      return r'MW';
    case Enum$CountryCode.MY:
      return r'MY';
    case Enum$CountryCode.MV:
      return r'MV';
    case Enum$CountryCode.ML:
      return r'ML';
    case Enum$CountryCode.MT:
      return r'MT';
    case Enum$CountryCode.MQ:
      return r'MQ';
    case Enum$CountryCode.MR:
      return r'MR';
    case Enum$CountryCode.MU:
      return r'MU';
    case Enum$CountryCode.YT:
      return r'YT';
    case Enum$CountryCode.MX:
      return r'MX';
    case Enum$CountryCode.MD:
      return r'MD';
    case Enum$CountryCode.MC:
      return r'MC';
    case Enum$CountryCode.MN:
      return r'MN';
    case Enum$CountryCode.ME:
      return r'ME';
    case Enum$CountryCode.MS:
      return r'MS';
    case Enum$CountryCode.MA:
      return r'MA';
    case Enum$CountryCode.MZ:
      return r'MZ';
    case Enum$CountryCode.MM:
      return r'MM';
    case Enum$CountryCode.NA:
      return r'NA';
    case Enum$CountryCode.NR:
      return r'NR';
    case Enum$CountryCode.NP:
      return r'NP';
    case Enum$CountryCode.NL:
      return r'NL';
    case Enum$CountryCode.AN:
      return r'AN';
    case Enum$CountryCode.NC:
      return r'NC';
    case Enum$CountryCode.NZ:
      return r'NZ';
    case Enum$CountryCode.NI:
      return r'NI';
    case Enum$CountryCode.NE:
      return r'NE';
    case Enum$CountryCode.NG:
      return r'NG';
    case Enum$CountryCode.NU:
      return r'NU';
    case Enum$CountryCode.NF:
      return r'NF';
    case Enum$CountryCode.MK:
      return r'MK';
    case Enum$CountryCode.NO:
      return r'NO';
    case Enum$CountryCode.OM:
      return r'OM';
    case Enum$CountryCode.PK:
      return r'PK';
    case Enum$CountryCode.PS:
      return r'PS';
    case Enum$CountryCode.PA:
      return r'PA';
    case Enum$CountryCode.PG:
      return r'PG';
    case Enum$CountryCode.PY:
      return r'PY';
    case Enum$CountryCode.PE:
      return r'PE';
    case Enum$CountryCode.PH:
      return r'PH';
    case Enum$CountryCode.PN:
      return r'PN';
    case Enum$CountryCode.PL:
      return r'PL';
    case Enum$CountryCode.PT:
      return r'PT';
    case Enum$CountryCode.QA:
      return r'QA';
    case Enum$CountryCode.CM:
      return r'CM';
    case Enum$CountryCode.RE:
      return r'RE';
    case Enum$CountryCode.RO:
      return r'RO';
    case Enum$CountryCode.RU:
      return r'RU';
    case Enum$CountryCode.RW:
      return r'RW';
    case Enum$CountryCode.BL:
      return r'BL';
    case Enum$CountryCode.SH:
      return r'SH';
    case Enum$CountryCode.KN:
      return r'KN';
    case Enum$CountryCode.LC:
      return r'LC';
    case Enum$CountryCode.MF:
      return r'MF';
    case Enum$CountryCode.PM:
      return r'PM';
    case Enum$CountryCode.WS:
      return r'WS';
    case Enum$CountryCode.SM:
      return r'SM';
    case Enum$CountryCode.ST:
      return r'ST';
    case Enum$CountryCode.SA:
      return r'SA';
    case Enum$CountryCode.SN:
      return r'SN';
    case Enum$CountryCode.RS:
      return r'RS';
    case Enum$CountryCode.SC:
      return r'SC';
    case Enum$CountryCode.SL:
      return r'SL';
    case Enum$CountryCode.SG:
      return r'SG';
    case Enum$CountryCode.SX:
      return r'SX';
    case Enum$CountryCode.SK:
      return r'SK';
    case Enum$CountryCode.SI:
      return r'SI';
    case Enum$CountryCode.SB:
      return r'SB';
    case Enum$CountryCode.SO:
      return r'SO';
    case Enum$CountryCode.ZA:
      return r'ZA';
    case Enum$CountryCode.GS:
      return r'GS';
    case Enum$CountryCode.KR:
      return r'KR';
    case Enum$CountryCode.SS:
      return r'SS';
    case Enum$CountryCode.ES:
      return r'ES';
    case Enum$CountryCode.LK:
      return r'LK';
    case Enum$CountryCode.VC:
      return r'VC';
    case Enum$CountryCode.SD:
      return r'SD';
    case Enum$CountryCode.SR:
      return r'SR';
    case Enum$CountryCode.SJ:
      return r'SJ';
    case Enum$CountryCode.SE:
      return r'SE';
    case Enum$CountryCode.CH:
      return r'CH';
    case Enum$CountryCode.SY:
      return r'SY';
    case Enum$CountryCode.TW:
      return r'TW';
    case Enum$CountryCode.TJ:
      return r'TJ';
    case Enum$CountryCode.TZ:
      return r'TZ';
    case Enum$CountryCode.TH:
      return r'TH';
    case Enum$CountryCode.TL:
      return r'TL';
    case Enum$CountryCode.TG:
      return r'TG';
    case Enum$CountryCode.TK:
      return r'TK';
    case Enum$CountryCode.TO:
      return r'TO';
    case Enum$CountryCode.TT:
      return r'TT';
    case Enum$CountryCode.TA:
      return r'TA';
    case Enum$CountryCode.TN:
      return r'TN';
    case Enum$CountryCode.TR:
      return r'TR';
    case Enum$CountryCode.TM:
      return r'TM';
    case Enum$CountryCode.TC:
      return r'TC';
    case Enum$CountryCode.TV:
      return r'TV';
    case Enum$CountryCode.UG:
      return r'UG';
    case Enum$CountryCode.UA:
      return r'UA';
    case Enum$CountryCode.AE:
      return r'AE';
    case Enum$CountryCode.GB:
      return r'GB';
    case Enum$CountryCode.US:
      return r'US';
    case Enum$CountryCode.UM:
      return r'UM';
    case Enum$CountryCode.UY:
      return r'UY';
    case Enum$CountryCode.UZ:
      return r'UZ';
    case Enum$CountryCode.VU:
      return r'VU';
    case Enum$CountryCode.VE:
      return r'VE';
    case Enum$CountryCode.VN:
      return r'VN';
    case Enum$CountryCode.VG:
      return r'VG';
    case Enum$CountryCode.WF:
      return r'WF';
    case Enum$CountryCode.EH:
      return r'EH';
    case Enum$CountryCode.YE:
      return r'YE';
    case Enum$CountryCode.ZM:
      return r'ZM';
    case Enum$CountryCode.ZW:
      return r'ZW';
    case Enum$CountryCode.ZZ:
      return r'ZZ';
    case Enum$CountryCode.$unknown:
      return r'$unknown';
  }
}

Enum$CountryCode fromJson$Enum$CountryCode(String value) {
  switch (value) {
    case r'AF':
      return Enum$CountryCode.AF;
    case r'AX':
      return Enum$CountryCode.AX;
    case r'AL':
      return Enum$CountryCode.AL;
    case r'DZ':
      return Enum$CountryCode.DZ;
    case r'AD':
      return Enum$CountryCode.AD;
    case r'AO':
      return Enum$CountryCode.AO;
    case r'AI':
      return Enum$CountryCode.AI;
    case r'AG':
      return Enum$CountryCode.AG;
    case r'AR':
      return Enum$CountryCode.AR;
    case r'AM':
      return Enum$CountryCode.AM;
    case r'AW':
      return Enum$CountryCode.AW;
    case r'AC':
      return Enum$CountryCode.AC;
    case r'AU':
      return Enum$CountryCode.AU;
    case r'AT':
      return Enum$CountryCode.AT;
    case r'AZ':
      return Enum$CountryCode.AZ;
    case r'BS':
      return Enum$CountryCode.BS;
    case r'BH':
      return Enum$CountryCode.BH;
    case r'BD':
      return Enum$CountryCode.BD;
    case r'BB':
      return Enum$CountryCode.BB;
    case r'BY':
      return Enum$CountryCode.BY;
    case r'BE':
      return Enum$CountryCode.BE;
    case r'BZ':
      return Enum$CountryCode.BZ;
    case r'BJ':
      return Enum$CountryCode.BJ;
    case r'BM':
      return Enum$CountryCode.BM;
    case r'BT':
      return Enum$CountryCode.BT;
    case r'BO':
      return Enum$CountryCode.BO;
    case r'BA':
      return Enum$CountryCode.BA;
    case r'BW':
      return Enum$CountryCode.BW;
    case r'BV':
      return Enum$CountryCode.BV;
    case r'BR':
      return Enum$CountryCode.BR;
    case r'IO':
      return Enum$CountryCode.IO;
    case r'BN':
      return Enum$CountryCode.BN;
    case r'BG':
      return Enum$CountryCode.BG;
    case r'BF':
      return Enum$CountryCode.BF;
    case r'BI':
      return Enum$CountryCode.BI;
    case r'KH':
      return Enum$CountryCode.KH;
    case r'CA':
      return Enum$CountryCode.CA;
    case r'CV':
      return Enum$CountryCode.CV;
    case r'BQ':
      return Enum$CountryCode.BQ;
    case r'KY':
      return Enum$CountryCode.KY;
    case r'CF':
      return Enum$CountryCode.CF;
    case r'TD':
      return Enum$CountryCode.TD;
    case r'CL':
      return Enum$CountryCode.CL;
    case r'CN':
      return Enum$CountryCode.CN;
    case r'CX':
      return Enum$CountryCode.CX;
    case r'CC':
      return Enum$CountryCode.CC;
    case r'CO':
      return Enum$CountryCode.CO;
    case r'KM':
      return Enum$CountryCode.KM;
    case r'CG':
      return Enum$CountryCode.CG;
    case r'CD':
      return Enum$CountryCode.CD;
    case r'CK':
      return Enum$CountryCode.CK;
    case r'CR':
      return Enum$CountryCode.CR;
    case r'HR':
      return Enum$CountryCode.HR;
    case r'CU':
      return Enum$CountryCode.CU;
    case r'CW':
      return Enum$CountryCode.CW;
    case r'CY':
      return Enum$CountryCode.CY;
    case r'CZ':
      return Enum$CountryCode.CZ;
    case r'CI':
      return Enum$CountryCode.CI;
    case r'DK':
      return Enum$CountryCode.DK;
    case r'DJ':
      return Enum$CountryCode.DJ;
    case r'DM':
      return Enum$CountryCode.DM;
    case r'DO':
      return Enum$CountryCode.DO;
    case r'EC':
      return Enum$CountryCode.EC;
    case r'EG':
      return Enum$CountryCode.EG;
    case r'SV':
      return Enum$CountryCode.SV;
    case r'GQ':
      return Enum$CountryCode.GQ;
    case r'ER':
      return Enum$CountryCode.ER;
    case r'EE':
      return Enum$CountryCode.EE;
    case r'SZ':
      return Enum$CountryCode.SZ;
    case r'ET':
      return Enum$CountryCode.ET;
    case r'FK':
      return Enum$CountryCode.FK;
    case r'FO':
      return Enum$CountryCode.FO;
    case r'FJ':
      return Enum$CountryCode.FJ;
    case r'FI':
      return Enum$CountryCode.FI;
    case r'FR':
      return Enum$CountryCode.FR;
    case r'GF':
      return Enum$CountryCode.GF;
    case r'PF':
      return Enum$CountryCode.PF;
    case r'TF':
      return Enum$CountryCode.TF;
    case r'GA':
      return Enum$CountryCode.GA;
    case r'GM':
      return Enum$CountryCode.GM;
    case r'GE':
      return Enum$CountryCode.GE;
    case r'DE':
      return Enum$CountryCode.DE;
    case r'GH':
      return Enum$CountryCode.GH;
    case r'GI':
      return Enum$CountryCode.GI;
    case r'GR':
      return Enum$CountryCode.GR;
    case r'GL':
      return Enum$CountryCode.GL;
    case r'GD':
      return Enum$CountryCode.GD;
    case r'GP':
      return Enum$CountryCode.GP;
    case r'GT':
      return Enum$CountryCode.GT;
    case r'GG':
      return Enum$CountryCode.GG;
    case r'GN':
      return Enum$CountryCode.GN;
    case r'GW':
      return Enum$CountryCode.GW;
    case r'GY':
      return Enum$CountryCode.GY;
    case r'HT':
      return Enum$CountryCode.HT;
    case r'HM':
      return Enum$CountryCode.HM;
    case r'VA':
      return Enum$CountryCode.VA;
    case r'HN':
      return Enum$CountryCode.HN;
    case r'HK':
      return Enum$CountryCode.HK;
    case r'HU':
      return Enum$CountryCode.HU;
    case r'IS':
      return Enum$CountryCode.IS;
    case r'IN':
      return Enum$CountryCode.IN;
    case r'ID':
      return Enum$CountryCode.ID;
    case r'IR':
      return Enum$CountryCode.IR;
    case r'IQ':
      return Enum$CountryCode.IQ;
    case r'IE':
      return Enum$CountryCode.IE;
    case r'IM':
      return Enum$CountryCode.IM;
    case r'IL':
      return Enum$CountryCode.IL;
    case r'IT':
      return Enum$CountryCode.IT;
    case r'JM':
      return Enum$CountryCode.JM;
    case r'JP':
      return Enum$CountryCode.JP;
    case r'JE':
      return Enum$CountryCode.JE;
    case r'JO':
      return Enum$CountryCode.JO;
    case r'KZ':
      return Enum$CountryCode.KZ;
    case r'KE':
      return Enum$CountryCode.KE;
    case r'KI':
      return Enum$CountryCode.KI;
    case r'KP':
      return Enum$CountryCode.KP;
    case r'XK':
      return Enum$CountryCode.XK;
    case r'KW':
      return Enum$CountryCode.KW;
    case r'KG':
      return Enum$CountryCode.KG;
    case r'LA':
      return Enum$CountryCode.LA;
    case r'LV':
      return Enum$CountryCode.LV;
    case r'LB':
      return Enum$CountryCode.LB;
    case r'LS':
      return Enum$CountryCode.LS;
    case r'LR':
      return Enum$CountryCode.LR;
    case r'LY':
      return Enum$CountryCode.LY;
    case r'LI':
      return Enum$CountryCode.LI;
    case r'LT':
      return Enum$CountryCode.LT;
    case r'LU':
      return Enum$CountryCode.LU;
    case r'MO':
      return Enum$CountryCode.MO;
    case r'MG':
      return Enum$CountryCode.MG;
    case r'MW':
      return Enum$CountryCode.MW;
    case r'MY':
      return Enum$CountryCode.MY;
    case r'MV':
      return Enum$CountryCode.MV;
    case r'ML':
      return Enum$CountryCode.ML;
    case r'MT':
      return Enum$CountryCode.MT;
    case r'MQ':
      return Enum$CountryCode.MQ;
    case r'MR':
      return Enum$CountryCode.MR;
    case r'MU':
      return Enum$CountryCode.MU;
    case r'YT':
      return Enum$CountryCode.YT;
    case r'MX':
      return Enum$CountryCode.MX;
    case r'MD':
      return Enum$CountryCode.MD;
    case r'MC':
      return Enum$CountryCode.MC;
    case r'MN':
      return Enum$CountryCode.MN;
    case r'ME':
      return Enum$CountryCode.ME;
    case r'MS':
      return Enum$CountryCode.MS;
    case r'MA':
      return Enum$CountryCode.MA;
    case r'MZ':
      return Enum$CountryCode.MZ;
    case r'MM':
      return Enum$CountryCode.MM;
    case r'NA':
      return Enum$CountryCode.NA;
    case r'NR':
      return Enum$CountryCode.NR;
    case r'NP':
      return Enum$CountryCode.NP;
    case r'NL':
      return Enum$CountryCode.NL;
    case r'AN':
      return Enum$CountryCode.AN;
    case r'NC':
      return Enum$CountryCode.NC;
    case r'NZ':
      return Enum$CountryCode.NZ;
    case r'NI':
      return Enum$CountryCode.NI;
    case r'NE':
      return Enum$CountryCode.NE;
    case r'NG':
      return Enum$CountryCode.NG;
    case r'NU':
      return Enum$CountryCode.NU;
    case r'NF':
      return Enum$CountryCode.NF;
    case r'MK':
      return Enum$CountryCode.MK;
    case r'NO':
      return Enum$CountryCode.NO;
    case r'OM':
      return Enum$CountryCode.OM;
    case r'PK':
      return Enum$CountryCode.PK;
    case r'PS':
      return Enum$CountryCode.PS;
    case r'PA':
      return Enum$CountryCode.PA;
    case r'PG':
      return Enum$CountryCode.PG;
    case r'PY':
      return Enum$CountryCode.PY;
    case r'PE':
      return Enum$CountryCode.PE;
    case r'PH':
      return Enum$CountryCode.PH;
    case r'PN':
      return Enum$CountryCode.PN;
    case r'PL':
      return Enum$CountryCode.PL;
    case r'PT':
      return Enum$CountryCode.PT;
    case r'QA':
      return Enum$CountryCode.QA;
    case r'CM':
      return Enum$CountryCode.CM;
    case r'RE':
      return Enum$CountryCode.RE;
    case r'RO':
      return Enum$CountryCode.RO;
    case r'RU':
      return Enum$CountryCode.RU;
    case r'RW':
      return Enum$CountryCode.RW;
    case r'BL':
      return Enum$CountryCode.BL;
    case r'SH':
      return Enum$CountryCode.SH;
    case r'KN':
      return Enum$CountryCode.KN;
    case r'LC':
      return Enum$CountryCode.LC;
    case r'MF':
      return Enum$CountryCode.MF;
    case r'PM':
      return Enum$CountryCode.PM;
    case r'WS':
      return Enum$CountryCode.WS;
    case r'SM':
      return Enum$CountryCode.SM;
    case r'ST':
      return Enum$CountryCode.ST;
    case r'SA':
      return Enum$CountryCode.SA;
    case r'SN':
      return Enum$CountryCode.SN;
    case r'RS':
      return Enum$CountryCode.RS;
    case r'SC':
      return Enum$CountryCode.SC;
    case r'SL':
      return Enum$CountryCode.SL;
    case r'SG':
      return Enum$CountryCode.SG;
    case r'SX':
      return Enum$CountryCode.SX;
    case r'SK':
      return Enum$CountryCode.SK;
    case r'SI':
      return Enum$CountryCode.SI;
    case r'SB':
      return Enum$CountryCode.SB;
    case r'SO':
      return Enum$CountryCode.SO;
    case r'ZA':
      return Enum$CountryCode.ZA;
    case r'GS':
      return Enum$CountryCode.GS;
    case r'KR':
      return Enum$CountryCode.KR;
    case r'SS':
      return Enum$CountryCode.SS;
    case r'ES':
      return Enum$CountryCode.ES;
    case r'LK':
      return Enum$CountryCode.LK;
    case r'VC':
      return Enum$CountryCode.VC;
    case r'SD':
      return Enum$CountryCode.SD;
    case r'SR':
      return Enum$CountryCode.SR;
    case r'SJ':
      return Enum$CountryCode.SJ;
    case r'SE':
      return Enum$CountryCode.SE;
    case r'CH':
      return Enum$CountryCode.CH;
    case r'SY':
      return Enum$CountryCode.SY;
    case r'TW':
      return Enum$CountryCode.TW;
    case r'TJ':
      return Enum$CountryCode.TJ;
    case r'TZ':
      return Enum$CountryCode.TZ;
    case r'TH':
      return Enum$CountryCode.TH;
    case r'TL':
      return Enum$CountryCode.TL;
    case r'TG':
      return Enum$CountryCode.TG;
    case r'TK':
      return Enum$CountryCode.TK;
    case r'TO':
      return Enum$CountryCode.TO;
    case r'TT':
      return Enum$CountryCode.TT;
    case r'TA':
      return Enum$CountryCode.TA;
    case r'TN':
      return Enum$CountryCode.TN;
    case r'TR':
      return Enum$CountryCode.TR;
    case r'TM':
      return Enum$CountryCode.TM;
    case r'TC':
      return Enum$CountryCode.TC;
    case r'TV':
      return Enum$CountryCode.TV;
    case r'UG':
      return Enum$CountryCode.UG;
    case r'UA':
      return Enum$CountryCode.UA;
    case r'AE':
      return Enum$CountryCode.AE;
    case r'GB':
      return Enum$CountryCode.GB;
    case r'US':
      return Enum$CountryCode.US;
    case r'UM':
      return Enum$CountryCode.UM;
    case r'UY':
      return Enum$CountryCode.UY;
    case r'UZ':
      return Enum$CountryCode.UZ;
    case r'VU':
      return Enum$CountryCode.VU;
    case r'VE':
      return Enum$CountryCode.VE;
    case r'VN':
      return Enum$CountryCode.VN;
    case r'VG':
      return Enum$CountryCode.VG;
    case r'WF':
      return Enum$CountryCode.WF;
    case r'EH':
      return Enum$CountryCode.EH;
    case r'YE':
      return Enum$CountryCode.YE;
    case r'ZM':
      return Enum$CountryCode.ZM;
    case r'ZW':
      return Enum$CountryCode.ZW;
    case r'ZZ':
      return Enum$CountryCode.ZZ;
    default:
      return Enum$CountryCode.$unknown;
  }
}

enum Enum$CropRegion { CENTER, TOP, BOTTOM, LEFT, RIGHT, $unknown }

String toJson$Enum$CropRegion(Enum$CropRegion e) {
  switch (e) {
    case Enum$CropRegion.CENTER:
      return r'CENTER';
    case Enum$CropRegion.TOP:
      return r'TOP';
    case Enum$CropRegion.BOTTOM:
      return r'BOTTOM';
    case Enum$CropRegion.LEFT:
      return r'LEFT';
    case Enum$CropRegion.RIGHT:
      return r'RIGHT';
    case Enum$CropRegion.$unknown:
      return r'$unknown';
  }
}

Enum$CropRegion fromJson$Enum$CropRegion(String value) {
  switch (value) {
    case r'CENTER':
      return Enum$CropRegion.CENTER;
    case r'TOP':
      return Enum$CropRegion.TOP;
    case r'BOTTOM':
      return Enum$CropRegion.BOTTOM;
    case r'LEFT':
      return Enum$CropRegion.LEFT;
    case r'RIGHT':
      return Enum$CropRegion.RIGHT;
    default:
      return Enum$CropRegion.$unknown;
  }
}

enum Enum$CurrencyCode {
  USD,
  EUR,
  GBP,
  CAD,
  AFN,
  ALL,
  DZD,
  AOA,
  ARS,
  AMD,
  AWG,
  AUD,
  BBD,
  AZN,
  BDT,
  BSD,
  BHD,
  BIF,
  BZD,
  BMD,
  BTN,
  BAM,
  BRL,
  BOB,
  BWP,
  BND,
  BGN,
  MMK,
  KHR,
  CVE,
  KYD,
  XAF,
  CLP,
  CNY,
  COP,
  KMF,
  CDF,
  CRC,
  HRK,
  CZK,
  DKK,
  DOP,
  XCD,
  EGP,
  ERN,
  ETB,
  FKP,
  XPF,
  FJD,
  GIP,
  GMD,
  GHS,
  GTQ,
  GYD,
  GEL,
  HTG,
  HNL,
  HKD,
  HUF,
  ISK,
  INR,
  IDR,
  ILS,
  IQD,
  JMD,
  JPY,
  JEP,
  JOD,
  KZT,
  KES,
  KID,
  KWD,
  KGS,
  LAK,
  LVL,
  LBP,
  LSL,
  LRD,
  LTL,
  MGA,
  MKD,
  MOP,
  MWK,
  MVR,
  MRU,
  MXN,
  MYR,
  MUR,
  MDL,
  MAD,
  MNT,
  MZN,
  NAD,
  NPR,
  ANG,
  NZD,
  NIO,
  NGN,
  NOK,
  OMR,
  PAB,
  PKR,
  PGK,
  PYG,
  PEN,
  PHP,
  PLN,
  QAR,
  RON,
  RUB,
  RWF,
  WST,
  SHP,
  SAR,
  RSD,
  SCR,
  SGD,
  SDG,
  SOS,
  SYP,
  ZAR,
  KRW,
  SSP,
  SBD,
  LKR,
  SRD,
  SZL,
  SEK,
  CHF,
  TWD,
  THB,
  TZS,
  TTD,
  TND,
  TRY,
  TMT,
  UGX,
  UAH,
  AED,
  UYU,
  UZS,
  VUV,
  VES,
  VND,
  XOF,
  YER,
  ZMW,
  BYN,
  @Deprecated(
      '`BYR` is deprecated. Use `BYN` available from version `2021-01` onwards instead.')
  BYR,
  DJF,
  GNF,
  IRR,
  LYD,
  SLL,
  @Deprecated(
      '`STD` is deprecated. Use `STN` available from version `2022-07` onwards instead.')
  STD,
  STN,
  TJS,
  TOP,
  VED,
  @Deprecated(
      '`VEF` is deprecated. Use `VES` available from version `2020-10` onwards instead.')
  VEF,
  XXX,
  $unknown
}

String toJson$Enum$CurrencyCode(Enum$CurrencyCode e) {
  switch (e) {
    case Enum$CurrencyCode.USD:
      return r'USD';
    case Enum$CurrencyCode.EUR:
      return r'EUR';
    case Enum$CurrencyCode.GBP:
      return r'GBP';
    case Enum$CurrencyCode.CAD:
      return r'CAD';
    case Enum$CurrencyCode.AFN:
      return r'AFN';
    case Enum$CurrencyCode.ALL:
      return r'ALL';
    case Enum$CurrencyCode.DZD:
      return r'DZD';
    case Enum$CurrencyCode.AOA:
      return r'AOA';
    case Enum$CurrencyCode.ARS:
      return r'ARS';
    case Enum$CurrencyCode.AMD:
      return r'AMD';
    case Enum$CurrencyCode.AWG:
      return r'AWG';
    case Enum$CurrencyCode.AUD:
      return r'AUD';
    case Enum$CurrencyCode.BBD:
      return r'BBD';
    case Enum$CurrencyCode.AZN:
      return r'AZN';
    case Enum$CurrencyCode.BDT:
      return r'BDT';
    case Enum$CurrencyCode.BSD:
      return r'BSD';
    case Enum$CurrencyCode.BHD:
      return r'BHD';
    case Enum$CurrencyCode.BIF:
      return r'BIF';
    case Enum$CurrencyCode.BZD:
      return r'BZD';
    case Enum$CurrencyCode.BMD:
      return r'BMD';
    case Enum$CurrencyCode.BTN:
      return r'BTN';
    case Enum$CurrencyCode.BAM:
      return r'BAM';
    case Enum$CurrencyCode.BRL:
      return r'BRL';
    case Enum$CurrencyCode.BOB:
      return r'BOB';
    case Enum$CurrencyCode.BWP:
      return r'BWP';
    case Enum$CurrencyCode.BND:
      return r'BND';
    case Enum$CurrencyCode.BGN:
      return r'BGN';
    case Enum$CurrencyCode.MMK:
      return r'MMK';
    case Enum$CurrencyCode.KHR:
      return r'KHR';
    case Enum$CurrencyCode.CVE:
      return r'CVE';
    case Enum$CurrencyCode.KYD:
      return r'KYD';
    case Enum$CurrencyCode.XAF:
      return r'XAF';
    case Enum$CurrencyCode.CLP:
      return r'CLP';
    case Enum$CurrencyCode.CNY:
      return r'CNY';
    case Enum$CurrencyCode.COP:
      return r'COP';
    case Enum$CurrencyCode.KMF:
      return r'KMF';
    case Enum$CurrencyCode.CDF:
      return r'CDF';
    case Enum$CurrencyCode.CRC:
      return r'CRC';
    case Enum$CurrencyCode.HRK:
      return r'HRK';
    case Enum$CurrencyCode.CZK:
      return r'CZK';
    case Enum$CurrencyCode.DKK:
      return r'DKK';
    case Enum$CurrencyCode.DOP:
      return r'DOP';
    case Enum$CurrencyCode.XCD:
      return r'XCD';
    case Enum$CurrencyCode.EGP:
      return r'EGP';
    case Enum$CurrencyCode.ERN:
      return r'ERN';
    case Enum$CurrencyCode.ETB:
      return r'ETB';
    case Enum$CurrencyCode.FKP:
      return r'FKP';
    case Enum$CurrencyCode.XPF:
      return r'XPF';
    case Enum$CurrencyCode.FJD:
      return r'FJD';
    case Enum$CurrencyCode.GIP:
      return r'GIP';
    case Enum$CurrencyCode.GMD:
      return r'GMD';
    case Enum$CurrencyCode.GHS:
      return r'GHS';
    case Enum$CurrencyCode.GTQ:
      return r'GTQ';
    case Enum$CurrencyCode.GYD:
      return r'GYD';
    case Enum$CurrencyCode.GEL:
      return r'GEL';
    case Enum$CurrencyCode.HTG:
      return r'HTG';
    case Enum$CurrencyCode.HNL:
      return r'HNL';
    case Enum$CurrencyCode.HKD:
      return r'HKD';
    case Enum$CurrencyCode.HUF:
      return r'HUF';
    case Enum$CurrencyCode.ISK:
      return r'ISK';
    case Enum$CurrencyCode.INR:
      return r'INR';
    case Enum$CurrencyCode.IDR:
      return r'IDR';
    case Enum$CurrencyCode.ILS:
      return r'ILS';
    case Enum$CurrencyCode.IQD:
      return r'IQD';
    case Enum$CurrencyCode.JMD:
      return r'JMD';
    case Enum$CurrencyCode.JPY:
      return r'JPY';
    case Enum$CurrencyCode.JEP:
      return r'JEP';
    case Enum$CurrencyCode.JOD:
      return r'JOD';
    case Enum$CurrencyCode.KZT:
      return r'KZT';
    case Enum$CurrencyCode.KES:
      return r'KES';
    case Enum$CurrencyCode.KID:
      return r'KID';
    case Enum$CurrencyCode.KWD:
      return r'KWD';
    case Enum$CurrencyCode.KGS:
      return r'KGS';
    case Enum$CurrencyCode.LAK:
      return r'LAK';
    case Enum$CurrencyCode.LVL:
      return r'LVL';
    case Enum$CurrencyCode.LBP:
      return r'LBP';
    case Enum$CurrencyCode.LSL:
      return r'LSL';
    case Enum$CurrencyCode.LRD:
      return r'LRD';
    case Enum$CurrencyCode.LTL:
      return r'LTL';
    case Enum$CurrencyCode.MGA:
      return r'MGA';
    case Enum$CurrencyCode.MKD:
      return r'MKD';
    case Enum$CurrencyCode.MOP:
      return r'MOP';
    case Enum$CurrencyCode.MWK:
      return r'MWK';
    case Enum$CurrencyCode.MVR:
      return r'MVR';
    case Enum$CurrencyCode.MRU:
      return r'MRU';
    case Enum$CurrencyCode.MXN:
      return r'MXN';
    case Enum$CurrencyCode.MYR:
      return r'MYR';
    case Enum$CurrencyCode.MUR:
      return r'MUR';
    case Enum$CurrencyCode.MDL:
      return r'MDL';
    case Enum$CurrencyCode.MAD:
      return r'MAD';
    case Enum$CurrencyCode.MNT:
      return r'MNT';
    case Enum$CurrencyCode.MZN:
      return r'MZN';
    case Enum$CurrencyCode.NAD:
      return r'NAD';
    case Enum$CurrencyCode.NPR:
      return r'NPR';
    case Enum$CurrencyCode.ANG:
      return r'ANG';
    case Enum$CurrencyCode.NZD:
      return r'NZD';
    case Enum$CurrencyCode.NIO:
      return r'NIO';
    case Enum$CurrencyCode.NGN:
      return r'NGN';
    case Enum$CurrencyCode.NOK:
      return r'NOK';
    case Enum$CurrencyCode.OMR:
      return r'OMR';
    case Enum$CurrencyCode.PAB:
      return r'PAB';
    case Enum$CurrencyCode.PKR:
      return r'PKR';
    case Enum$CurrencyCode.PGK:
      return r'PGK';
    case Enum$CurrencyCode.PYG:
      return r'PYG';
    case Enum$CurrencyCode.PEN:
      return r'PEN';
    case Enum$CurrencyCode.PHP:
      return r'PHP';
    case Enum$CurrencyCode.PLN:
      return r'PLN';
    case Enum$CurrencyCode.QAR:
      return r'QAR';
    case Enum$CurrencyCode.RON:
      return r'RON';
    case Enum$CurrencyCode.RUB:
      return r'RUB';
    case Enum$CurrencyCode.RWF:
      return r'RWF';
    case Enum$CurrencyCode.WST:
      return r'WST';
    case Enum$CurrencyCode.SHP:
      return r'SHP';
    case Enum$CurrencyCode.SAR:
      return r'SAR';
    case Enum$CurrencyCode.RSD:
      return r'RSD';
    case Enum$CurrencyCode.SCR:
      return r'SCR';
    case Enum$CurrencyCode.SGD:
      return r'SGD';
    case Enum$CurrencyCode.SDG:
      return r'SDG';
    case Enum$CurrencyCode.SOS:
      return r'SOS';
    case Enum$CurrencyCode.SYP:
      return r'SYP';
    case Enum$CurrencyCode.ZAR:
      return r'ZAR';
    case Enum$CurrencyCode.KRW:
      return r'KRW';
    case Enum$CurrencyCode.SSP:
      return r'SSP';
    case Enum$CurrencyCode.SBD:
      return r'SBD';
    case Enum$CurrencyCode.LKR:
      return r'LKR';
    case Enum$CurrencyCode.SRD:
      return r'SRD';
    case Enum$CurrencyCode.SZL:
      return r'SZL';
    case Enum$CurrencyCode.SEK:
      return r'SEK';
    case Enum$CurrencyCode.CHF:
      return r'CHF';
    case Enum$CurrencyCode.TWD:
      return r'TWD';
    case Enum$CurrencyCode.THB:
      return r'THB';
    case Enum$CurrencyCode.TZS:
      return r'TZS';
    case Enum$CurrencyCode.TTD:
      return r'TTD';
    case Enum$CurrencyCode.TND:
      return r'TND';
    case Enum$CurrencyCode.TRY:
      return r'TRY';
    case Enum$CurrencyCode.TMT:
      return r'TMT';
    case Enum$CurrencyCode.UGX:
      return r'UGX';
    case Enum$CurrencyCode.UAH:
      return r'UAH';
    case Enum$CurrencyCode.AED:
      return r'AED';
    case Enum$CurrencyCode.UYU:
      return r'UYU';
    case Enum$CurrencyCode.UZS:
      return r'UZS';
    case Enum$CurrencyCode.VUV:
      return r'VUV';
    case Enum$CurrencyCode.VES:
      return r'VES';
    case Enum$CurrencyCode.VND:
      return r'VND';
    case Enum$CurrencyCode.XOF:
      return r'XOF';
    case Enum$CurrencyCode.YER:
      return r'YER';
    case Enum$CurrencyCode.ZMW:
      return r'ZMW';
    case Enum$CurrencyCode.BYN:
      return r'BYN';
    case Enum$CurrencyCode.BYR:
      return r'BYR';
    case Enum$CurrencyCode.DJF:
      return r'DJF';
    case Enum$CurrencyCode.GNF:
      return r'GNF';
    case Enum$CurrencyCode.IRR:
      return r'IRR';
    case Enum$CurrencyCode.LYD:
      return r'LYD';
    case Enum$CurrencyCode.SLL:
      return r'SLL';
    case Enum$CurrencyCode.STD:
      return r'STD';
    case Enum$CurrencyCode.STN:
      return r'STN';
    case Enum$CurrencyCode.TJS:
      return r'TJS';
    case Enum$CurrencyCode.TOP:
      return r'TOP';
    case Enum$CurrencyCode.VED:
      return r'VED';
    case Enum$CurrencyCode.VEF:
      return r'VEF';
    case Enum$CurrencyCode.XXX:
      return r'XXX';
    case Enum$CurrencyCode.$unknown:
      return r'$unknown';
  }
}

Enum$CurrencyCode fromJson$Enum$CurrencyCode(String value) {
  switch (value) {
    case r'USD':
      return Enum$CurrencyCode.USD;
    case r'EUR':
      return Enum$CurrencyCode.EUR;
    case r'GBP':
      return Enum$CurrencyCode.GBP;
    case r'CAD':
      return Enum$CurrencyCode.CAD;
    case r'AFN':
      return Enum$CurrencyCode.AFN;
    case r'ALL':
      return Enum$CurrencyCode.ALL;
    case r'DZD':
      return Enum$CurrencyCode.DZD;
    case r'AOA':
      return Enum$CurrencyCode.AOA;
    case r'ARS':
      return Enum$CurrencyCode.ARS;
    case r'AMD':
      return Enum$CurrencyCode.AMD;
    case r'AWG':
      return Enum$CurrencyCode.AWG;
    case r'AUD':
      return Enum$CurrencyCode.AUD;
    case r'BBD':
      return Enum$CurrencyCode.BBD;
    case r'AZN':
      return Enum$CurrencyCode.AZN;
    case r'BDT':
      return Enum$CurrencyCode.BDT;
    case r'BSD':
      return Enum$CurrencyCode.BSD;
    case r'BHD':
      return Enum$CurrencyCode.BHD;
    case r'BIF':
      return Enum$CurrencyCode.BIF;
    case r'BZD':
      return Enum$CurrencyCode.BZD;
    case r'BMD':
      return Enum$CurrencyCode.BMD;
    case r'BTN':
      return Enum$CurrencyCode.BTN;
    case r'BAM':
      return Enum$CurrencyCode.BAM;
    case r'BRL':
      return Enum$CurrencyCode.BRL;
    case r'BOB':
      return Enum$CurrencyCode.BOB;
    case r'BWP':
      return Enum$CurrencyCode.BWP;
    case r'BND':
      return Enum$CurrencyCode.BND;
    case r'BGN':
      return Enum$CurrencyCode.BGN;
    case r'MMK':
      return Enum$CurrencyCode.MMK;
    case r'KHR':
      return Enum$CurrencyCode.KHR;
    case r'CVE':
      return Enum$CurrencyCode.CVE;
    case r'KYD':
      return Enum$CurrencyCode.KYD;
    case r'XAF':
      return Enum$CurrencyCode.XAF;
    case r'CLP':
      return Enum$CurrencyCode.CLP;
    case r'CNY':
      return Enum$CurrencyCode.CNY;
    case r'COP':
      return Enum$CurrencyCode.COP;
    case r'KMF':
      return Enum$CurrencyCode.KMF;
    case r'CDF':
      return Enum$CurrencyCode.CDF;
    case r'CRC':
      return Enum$CurrencyCode.CRC;
    case r'HRK':
      return Enum$CurrencyCode.HRK;
    case r'CZK':
      return Enum$CurrencyCode.CZK;
    case r'DKK':
      return Enum$CurrencyCode.DKK;
    case r'DOP':
      return Enum$CurrencyCode.DOP;
    case r'XCD':
      return Enum$CurrencyCode.XCD;
    case r'EGP':
      return Enum$CurrencyCode.EGP;
    case r'ERN':
      return Enum$CurrencyCode.ERN;
    case r'ETB':
      return Enum$CurrencyCode.ETB;
    case r'FKP':
      return Enum$CurrencyCode.FKP;
    case r'XPF':
      return Enum$CurrencyCode.XPF;
    case r'FJD':
      return Enum$CurrencyCode.FJD;
    case r'GIP':
      return Enum$CurrencyCode.GIP;
    case r'GMD':
      return Enum$CurrencyCode.GMD;
    case r'GHS':
      return Enum$CurrencyCode.GHS;
    case r'GTQ':
      return Enum$CurrencyCode.GTQ;
    case r'GYD':
      return Enum$CurrencyCode.GYD;
    case r'GEL':
      return Enum$CurrencyCode.GEL;
    case r'HTG':
      return Enum$CurrencyCode.HTG;
    case r'HNL':
      return Enum$CurrencyCode.HNL;
    case r'HKD':
      return Enum$CurrencyCode.HKD;
    case r'HUF':
      return Enum$CurrencyCode.HUF;
    case r'ISK':
      return Enum$CurrencyCode.ISK;
    case r'INR':
      return Enum$CurrencyCode.INR;
    case r'IDR':
      return Enum$CurrencyCode.IDR;
    case r'ILS':
      return Enum$CurrencyCode.ILS;
    case r'IQD':
      return Enum$CurrencyCode.IQD;
    case r'JMD':
      return Enum$CurrencyCode.JMD;
    case r'JPY':
      return Enum$CurrencyCode.JPY;
    case r'JEP':
      return Enum$CurrencyCode.JEP;
    case r'JOD':
      return Enum$CurrencyCode.JOD;
    case r'KZT':
      return Enum$CurrencyCode.KZT;
    case r'KES':
      return Enum$CurrencyCode.KES;
    case r'KID':
      return Enum$CurrencyCode.KID;
    case r'KWD':
      return Enum$CurrencyCode.KWD;
    case r'KGS':
      return Enum$CurrencyCode.KGS;
    case r'LAK':
      return Enum$CurrencyCode.LAK;
    case r'LVL':
      return Enum$CurrencyCode.LVL;
    case r'LBP':
      return Enum$CurrencyCode.LBP;
    case r'LSL':
      return Enum$CurrencyCode.LSL;
    case r'LRD':
      return Enum$CurrencyCode.LRD;
    case r'LTL':
      return Enum$CurrencyCode.LTL;
    case r'MGA':
      return Enum$CurrencyCode.MGA;
    case r'MKD':
      return Enum$CurrencyCode.MKD;
    case r'MOP':
      return Enum$CurrencyCode.MOP;
    case r'MWK':
      return Enum$CurrencyCode.MWK;
    case r'MVR':
      return Enum$CurrencyCode.MVR;
    case r'MRU':
      return Enum$CurrencyCode.MRU;
    case r'MXN':
      return Enum$CurrencyCode.MXN;
    case r'MYR':
      return Enum$CurrencyCode.MYR;
    case r'MUR':
      return Enum$CurrencyCode.MUR;
    case r'MDL':
      return Enum$CurrencyCode.MDL;
    case r'MAD':
      return Enum$CurrencyCode.MAD;
    case r'MNT':
      return Enum$CurrencyCode.MNT;
    case r'MZN':
      return Enum$CurrencyCode.MZN;
    case r'NAD':
      return Enum$CurrencyCode.NAD;
    case r'NPR':
      return Enum$CurrencyCode.NPR;
    case r'ANG':
      return Enum$CurrencyCode.ANG;
    case r'NZD':
      return Enum$CurrencyCode.NZD;
    case r'NIO':
      return Enum$CurrencyCode.NIO;
    case r'NGN':
      return Enum$CurrencyCode.NGN;
    case r'NOK':
      return Enum$CurrencyCode.NOK;
    case r'OMR':
      return Enum$CurrencyCode.OMR;
    case r'PAB':
      return Enum$CurrencyCode.PAB;
    case r'PKR':
      return Enum$CurrencyCode.PKR;
    case r'PGK':
      return Enum$CurrencyCode.PGK;
    case r'PYG':
      return Enum$CurrencyCode.PYG;
    case r'PEN':
      return Enum$CurrencyCode.PEN;
    case r'PHP':
      return Enum$CurrencyCode.PHP;
    case r'PLN':
      return Enum$CurrencyCode.PLN;
    case r'QAR':
      return Enum$CurrencyCode.QAR;
    case r'RON':
      return Enum$CurrencyCode.RON;
    case r'RUB':
      return Enum$CurrencyCode.RUB;
    case r'RWF':
      return Enum$CurrencyCode.RWF;
    case r'WST':
      return Enum$CurrencyCode.WST;
    case r'SHP':
      return Enum$CurrencyCode.SHP;
    case r'SAR':
      return Enum$CurrencyCode.SAR;
    case r'RSD':
      return Enum$CurrencyCode.RSD;
    case r'SCR':
      return Enum$CurrencyCode.SCR;
    case r'SGD':
      return Enum$CurrencyCode.SGD;
    case r'SDG':
      return Enum$CurrencyCode.SDG;
    case r'SOS':
      return Enum$CurrencyCode.SOS;
    case r'SYP':
      return Enum$CurrencyCode.SYP;
    case r'ZAR':
      return Enum$CurrencyCode.ZAR;
    case r'KRW':
      return Enum$CurrencyCode.KRW;
    case r'SSP':
      return Enum$CurrencyCode.SSP;
    case r'SBD':
      return Enum$CurrencyCode.SBD;
    case r'LKR':
      return Enum$CurrencyCode.LKR;
    case r'SRD':
      return Enum$CurrencyCode.SRD;
    case r'SZL':
      return Enum$CurrencyCode.SZL;
    case r'SEK':
      return Enum$CurrencyCode.SEK;
    case r'CHF':
      return Enum$CurrencyCode.CHF;
    case r'TWD':
      return Enum$CurrencyCode.TWD;
    case r'THB':
      return Enum$CurrencyCode.THB;
    case r'TZS':
      return Enum$CurrencyCode.TZS;
    case r'TTD':
      return Enum$CurrencyCode.TTD;
    case r'TND':
      return Enum$CurrencyCode.TND;
    case r'TRY':
      return Enum$CurrencyCode.TRY;
    case r'TMT':
      return Enum$CurrencyCode.TMT;
    case r'UGX':
      return Enum$CurrencyCode.UGX;
    case r'UAH':
      return Enum$CurrencyCode.UAH;
    case r'AED':
      return Enum$CurrencyCode.AED;
    case r'UYU':
      return Enum$CurrencyCode.UYU;
    case r'UZS':
      return Enum$CurrencyCode.UZS;
    case r'VUV':
      return Enum$CurrencyCode.VUV;
    case r'VES':
      return Enum$CurrencyCode.VES;
    case r'VND':
      return Enum$CurrencyCode.VND;
    case r'XOF':
      return Enum$CurrencyCode.XOF;
    case r'YER':
      return Enum$CurrencyCode.YER;
    case r'ZMW':
      return Enum$CurrencyCode.ZMW;
    case r'BYN':
      return Enum$CurrencyCode.BYN;
    case r'BYR':
      return Enum$CurrencyCode.BYR;
    case r'DJF':
      return Enum$CurrencyCode.DJF;
    case r'GNF':
      return Enum$CurrencyCode.GNF;
    case r'IRR':
      return Enum$CurrencyCode.IRR;
    case r'LYD':
      return Enum$CurrencyCode.LYD;
    case r'SLL':
      return Enum$CurrencyCode.SLL;
    case r'STD':
      return Enum$CurrencyCode.STD;
    case r'STN':
      return Enum$CurrencyCode.STN;
    case r'TJS':
      return Enum$CurrencyCode.TJS;
    case r'TOP':
      return Enum$CurrencyCode.TOP;
    case r'VED':
      return Enum$CurrencyCode.VED;
    case r'VEF':
      return Enum$CurrencyCode.VEF;
    case r'XXX':
      return Enum$CurrencyCode.XXX;
    default:
      return Enum$CurrencyCode.$unknown;
  }
}

enum Enum$CustomerErrorCode {
  BLANK,
  INVALID,
  TAKEN,
  TOO_LONG,
  TOO_SHORT,
  UNIDENTIFIED_CUSTOMER,
  CUSTOMER_DISABLED,
  PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE,
  CONTAINS_HTML_TAGS,
  CONTAINS_URL,
  TOKEN_INVALID,
  ALREADY_ENABLED,
  NOT_FOUND,
  BAD_DOMAIN,
  INVALID_MULTIPASS_REQUEST,
  $unknown
}

String toJson$Enum$CustomerErrorCode(Enum$CustomerErrorCode e) {
  switch (e) {
    case Enum$CustomerErrorCode.BLANK:
      return r'BLANK';
    case Enum$CustomerErrorCode.INVALID:
      return r'INVALID';
    case Enum$CustomerErrorCode.TAKEN:
      return r'TAKEN';
    case Enum$CustomerErrorCode.TOO_LONG:
      return r'TOO_LONG';
    case Enum$CustomerErrorCode.TOO_SHORT:
      return r'TOO_SHORT';
    case Enum$CustomerErrorCode.UNIDENTIFIED_CUSTOMER:
      return r'UNIDENTIFIED_CUSTOMER';
    case Enum$CustomerErrorCode.CUSTOMER_DISABLED:
      return r'CUSTOMER_DISABLED';
    case Enum$CustomerErrorCode.PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE:
      return r'PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE';
    case Enum$CustomerErrorCode.CONTAINS_HTML_TAGS:
      return r'CONTAINS_HTML_TAGS';
    case Enum$CustomerErrorCode.CONTAINS_URL:
      return r'CONTAINS_URL';
    case Enum$CustomerErrorCode.TOKEN_INVALID:
      return r'TOKEN_INVALID';
    case Enum$CustomerErrorCode.ALREADY_ENABLED:
      return r'ALREADY_ENABLED';
    case Enum$CustomerErrorCode.NOT_FOUND:
      return r'NOT_FOUND';
    case Enum$CustomerErrorCode.BAD_DOMAIN:
      return r'BAD_DOMAIN';
    case Enum$CustomerErrorCode.INVALID_MULTIPASS_REQUEST:
      return r'INVALID_MULTIPASS_REQUEST';
    case Enum$CustomerErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$CustomerErrorCode fromJson$Enum$CustomerErrorCode(String value) {
  switch (value) {
    case r'BLANK':
      return Enum$CustomerErrorCode.BLANK;
    case r'INVALID':
      return Enum$CustomerErrorCode.INVALID;
    case r'TAKEN':
      return Enum$CustomerErrorCode.TAKEN;
    case r'TOO_LONG':
      return Enum$CustomerErrorCode.TOO_LONG;
    case r'TOO_SHORT':
      return Enum$CustomerErrorCode.TOO_SHORT;
    case r'UNIDENTIFIED_CUSTOMER':
      return Enum$CustomerErrorCode.UNIDENTIFIED_CUSTOMER;
    case r'CUSTOMER_DISABLED':
      return Enum$CustomerErrorCode.CUSTOMER_DISABLED;
    case r'PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE':
      return Enum$CustomerErrorCode.PASSWORD_STARTS_OR_ENDS_WITH_WHITESPACE;
    case r'CONTAINS_HTML_TAGS':
      return Enum$CustomerErrorCode.CONTAINS_HTML_TAGS;
    case r'CONTAINS_URL':
      return Enum$CustomerErrorCode.CONTAINS_URL;
    case r'TOKEN_INVALID':
      return Enum$CustomerErrorCode.TOKEN_INVALID;
    case r'ALREADY_ENABLED':
      return Enum$CustomerErrorCode.ALREADY_ENABLED;
    case r'NOT_FOUND':
      return Enum$CustomerErrorCode.NOT_FOUND;
    case r'BAD_DOMAIN':
      return Enum$CustomerErrorCode.BAD_DOMAIN;
    case r'INVALID_MULTIPASS_REQUEST':
      return Enum$CustomerErrorCode.INVALID_MULTIPASS_REQUEST;
    default:
      return Enum$CustomerErrorCode.$unknown;
  }
}

enum Enum$DeliveryMethodType {
  SHIPPING,
  PICK_UP,
  RETAIL,
  LOCAL,
  PICKUP_POINT,
  NONE,
  $unknown
}

String toJson$Enum$DeliveryMethodType(Enum$DeliveryMethodType e) {
  switch (e) {
    case Enum$DeliveryMethodType.SHIPPING:
      return r'SHIPPING';
    case Enum$DeliveryMethodType.PICK_UP:
      return r'PICK_UP';
    case Enum$DeliveryMethodType.RETAIL:
      return r'RETAIL';
    case Enum$DeliveryMethodType.LOCAL:
      return r'LOCAL';
    case Enum$DeliveryMethodType.PICKUP_POINT:
      return r'PICKUP_POINT';
    case Enum$DeliveryMethodType.NONE:
      return r'NONE';
    case Enum$DeliveryMethodType.$unknown:
      return r'$unknown';
  }
}

Enum$DeliveryMethodType fromJson$Enum$DeliveryMethodType(String value) {
  switch (value) {
    case r'SHIPPING':
      return Enum$DeliveryMethodType.SHIPPING;
    case r'PICK_UP':
      return Enum$DeliveryMethodType.PICK_UP;
    case r'RETAIL':
      return Enum$DeliveryMethodType.RETAIL;
    case r'LOCAL':
      return Enum$DeliveryMethodType.LOCAL;
    case r'PICKUP_POINT':
      return Enum$DeliveryMethodType.PICKUP_POINT;
    case r'NONE':
      return Enum$DeliveryMethodType.NONE;
    default:
      return Enum$DeliveryMethodType.$unknown;
  }
}

enum Enum$DigitalWallet {
  APPLE_PAY,
  ANDROID_PAY,
  GOOGLE_PAY,
  SHOPIFY_PAY,
  $unknown
}

String toJson$Enum$DigitalWallet(Enum$DigitalWallet e) {
  switch (e) {
    case Enum$DigitalWallet.APPLE_PAY:
      return r'APPLE_PAY';
    case Enum$DigitalWallet.ANDROID_PAY:
      return r'ANDROID_PAY';
    case Enum$DigitalWallet.GOOGLE_PAY:
      return r'GOOGLE_PAY';
    case Enum$DigitalWallet.SHOPIFY_PAY:
      return r'SHOPIFY_PAY';
    case Enum$DigitalWallet.$unknown:
      return r'$unknown';
  }
}

Enum$DigitalWallet fromJson$Enum$DigitalWallet(String value) {
  switch (value) {
    case r'APPLE_PAY':
      return Enum$DigitalWallet.APPLE_PAY;
    case r'ANDROID_PAY':
      return Enum$DigitalWallet.ANDROID_PAY;
    case r'GOOGLE_PAY':
      return Enum$DigitalWallet.GOOGLE_PAY;
    case r'SHOPIFY_PAY':
      return Enum$DigitalWallet.SHOPIFY_PAY;
    default:
      return Enum$DigitalWallet.$unknown;
  }
}

enum Enum$DiscountApplicationAllocationMethod {
  ACROSS,
  EACH,
  @Deprecated('Use ACROSS instead.')
  ONE,
  $unknown
}

String toJson$Enum$DiscountApplicationAllocationMethod(
    Enum$DiscountApplicationAllocationMethod e) {
  switch (e) {
    case Enum$DiscountApplicationAllocationMethod.ACROSS:
      return r'ACROSS';
    case Enum$DiscountApplicationAllocationMethod.EACH:
      return r'EACH';
    case Enum$DiscountApplicationAllocationMethod.ONE:
      return r'ONE';
    case Enum$DiscountApplicationAllocationMethod.$unknown:
      return r'$unknown';
  }
}

Enum$DiscountApplicationAllocationMethod
    fromJson$Enum$DiscountApplicationAllocationMethod(String value) {
  switch (value) {
    case r'ACROSS':
      return Enum$DiscountApplicationAllocationMethod.ACROSS;
    case r'EACH':
      return Enum$DiscountApplicationAllocationMethod.EACH;
    case r'ONE':
      return Enum$DiscountApplicationAllocationMethod.ONE;
    default:
      return Enum$DiscountApplicationAllocationMethod.$unknown;
  }
}

enum Enum$DiscountApplicationTargetSelection {
  ALL,
  ENTITLED,
  EXPLICIT,
  $unknown
}

String toJson$Enum$DiscountApplicationTargetSelection(
    Enum$DiscountApplicationTargetSelection e) {
  switch (e) {
    case Enum$DiscountApplicationTargetSelection.ALL:
      return r'ALL';
    case Enum$DiscountApplicationTargetSelection.ENTITLED:
      return r'ENTITLED';
    case Enum$DiscountApplicationTargetSelection.EXPLICIT:
      return r'EXPLICIT';
    case Enum$DiscountApplicationTargetSelection.$unknown:
      return r'$unknown';
  }
}

Enum$DiscountApplicationTargetSelection
    fromJson$Enum$DiscountApplicationTargetSelection(String value) {
  switch (value) {
    case r'ALL':
      return Enum$DiscountApplicationTargetSelection.ALL;
    case r'ENTITLED':
      return Enum$DiscountApplicationTargetSelection.ENTITLED;
    case r'EXPLICIT':
      return Enum$DiscountApplicationTargetSelection.EXPLICIT;
    default:
      return Enum$DiscountApplicationTargetSelection.$unknown;
  }
}

enum Enum$DiscountApplicationTargetType { LINE_ITEM, SHIPPING_LINE, $unknown }

String toJson$Enum$DiscountApplicationTargetType(
    Enum$DiscountApplicationTargetType e) {
  switch (e) {
    case Enum$DiscountApplicationTargetType.LINE_ITEM:
      return r'LINE_ITEM';
    case Enum$DiscountApplicationTargetType.SHIPPING_LINE:
      return r'SHIPPING_LINE';
    case Enum$DiscountApplicationTargetType.$unknown:
      return r'$unknown';
  }
}

Enum$DiscountApplicationTargetType fromJson$Enum$DiscountApplicationTargetType(
    String value) {
  switch (value) {
    case r'LINE_ITEM':
      return Enum$DiscountApplicationTargetType.LINE_ITEM;
    case r'SHIPPING_LINE':
      return Enum$DiscountApplicationTargetType.SHIPPING_LINE;
    default:
      return Enum$DiscountApplicationTargetType.$unknown;
  }
}

enum Enum$FilterType { LIST, PRICE_RANGE, BOOLEAN, $unknown }

String toJson$Enum$FilterType(Enum$FilterType e) {
  switch (e) {
    case Enum$FilterType.LIST:
      return r'LIST';
    case Enum$FilterType.PRICE_RANGE:
      return r'PRICE_RANGE';
    case Enum$FilterType.BOOLEAN:
      return r'BOOLEAN';
    case Enum$FilterType.$unknown:
      return r'$unknown';
  }
}

Enum$FilterType fromJson$Enum$FilterType(String value) {
  switch (value) {
    case r'LIST':
      return Enum$FilterType.LIST;
    case r'PRICE_RANGE':
      return Enum$FilterType.PRICE_RANGE;
    case r'BOOLEAN':
      return Enum$FilterType.BOOLEAN;
    default:
      return Enum$FilterType.$unknown;
  }
}

enum Enum$ImageContentType { PNG, JPG, WEBP, $unknown }

String toJson$Enum$ImageContentType(Enum$ImageContentType e) {
  switch (e) {
    case Enum$ImageContentType.PNG:
      return r'PNG';
    case Enum$ImageContentType.JPG:
      return r'JPG';
    case Enum$ImageContentType.WEBP:
      return r'WEBP';
    case Enum$ImageContentType.$unknown:
      return r'$unknown';
  }
}

Enum$ImageContentType fromJson$Enum$ImageContentType(String value) {
  switch (value) {
    case r'PNG':
      return Enum$ImageContentType.PNG;
    case r'JPG':
      return Enum$ImageContentType.JPG;
    case r'WEBP':
      return Enum$ImageContentType.WEBP;
    default:
      return Enum$ImageContentType.$unknown;
  }
}

enum Enum$LanguageCode {
  AF,
  AK,
  AM,
  AR,
  AS,
  AZ,
  BE,
  BG,
  BM,
  BN,
  BO,
  BR,
  BS,
  CA,
  CE,
  CKB,
  CS,
  CY,
  DA,
  DE,
  DZ,
  EE,
  EL,
  EN,
  EO,
  ES,
  ET,
  EU,
  FA,
  FF,
  FI,
  FIL,
  FO,
  FR,
  FY,
  GA,
  GD,
  GL,
  GU,
  GV,
  HA,
  HE,
  HI,
  HR,
  HU,
  HY,
  IA,
  ID,
  IG,
  II,
  IS,
  IT,
  JA,
  JV,
  KA,
  KI,
  KK,
  KL,
  KM,
  KN,
  KO,
  KS,
  KU,
  KW,
  KY,
  LB,
  LG,
  LN,
  LO,
  LT,
  LU,
  LV,
  MG,
  MI,
  MK,
  ML,
  MN,
  MR,
  MS,
  MT,
  MY,
  NB,
  ND,
  NE,
  NL,
  NN,
  NO,
  OM,
  OR,
  OS,
  PA,
  PL,
  PS,
  PT_BR,
  PT_PT,
  QU,
  RM,
  RN,
  RO,
  RU,
  RW,
  SA,
  SC,
  SD,
  SE,
  SG,
  SI,
  SK,
  SL,
  SN,
  SO,
  SQ,
  SR,
  SU,
  SV,
  SW,
  TA,
  TE,
  TG,
  TH,
  TI,
  TK,
  TO,
  TR,
  TT,
  UG,
  UK,
  UR,
  UZ,
  VI,
  WO,
  XH,
  YI,
  YO,
  ZH_CN,
  ZH_TW,
  ZU,
  ZH,
  PT,
  CU,
  VO,
  LA,
  SH,
  MO,
  $unknown
}

String toJson$Enum$LanguageCode(Enum$LanguageCode e) {
  switch (e) {
    case Enum$LanguageCode.AF:
      return r'AF';
    case Enum$LanguageCode.AK:
      return r'AK';
    case Enum$LanguageCode.AM:
      return r'AM';
    case Enum$LanguageCode.AR:
      return r'AR';
    case Enum$LanguageCode.AS:
      return r'AS';
    case Enum$LanguageCode.AZ:
      return r'AZ';
    case Enum$LanguageCode.BE:
      return r'BE';
    case Enum$LanguageCode.BG:
      return r'BG';
    case Enum$LanguageCode.BM:
      return r'BM';
    case Enum$LanguageCode.BN:
      return r'BN';
    case Enum$LanguageCode.BO:
      return r'BO';
    case Enum$LanguageCode.BR:
      return r'BR';
    case Enum$LanguageCode.BS:
      return r'BS';
    case Enum$LanguageCode.CA:
      return r'CA';
    case Enum$LanguageCode.CE:
      return r'CE';
    case Enum$LanguageCode.CKB:
      return r'CKB';
    case Enum$LanguageCode.CS:
      return r'CS';
    case Enum$LanguageCode.CY:
      return r'CY';
    case Enum$LanguageCode.DA:
      return r'DA';
    case Enum$LanguageCode.DE:
      return r'DE';
    case Enum$LanguageCode.DZ:
      return r'DZ';
    case Enum$LanguageCode.EE:
      return r'EE';
    case Enum$LanguageCode.EL:
      return r'EL';
    case Enum$LanguageCode.EN:
      return r'EN';
    case Enum$LanguageCode.EO:
      return r'EO';
    case Enum$LanguageCode.ES:
      return r'ES';
    case Enum$LanguageCode.ET:
      return r'ET';
    case Enum$LanguageCode.EU:
      return r'EU';
    case Enum$LanguageCode.FA:
      return r'FA';
    case Enum$LanguageCode.FF:
      return r'FF';
    case Enum$LanguageCode.FI:
      return r'FI';
    case Enum$LanguageCode.FIL:
      return r'FIL';
    case Enum$LanguageCode.FO:
      return r'FO';
    case Enum$LanguageCode.FR:
      return r'FR';
    case Enum$LanguageCode.FY:
      return r'FY';
    case Enum$LanguageCode.GA:
      return r'GA';
    case Enum$LanguageCode.GD:
      return r'GD';
    case Enum$LanguageCode.GL:
      return r'GL';
    case Enum$LanguageCode.GU:
      return r'GU';
    case Enum$LanguageCode.GV:
      return r'GV';
    case Enum$LanguageCode.HA:
      return r'HA';
    case Enum$LanguageCode.HE:
      return r'HE';
    case Enum$LanguageCode.HI:
      return r'HI';
    case Enum$LanguageCode.HR:
      return r'HR';
    case Enum$LanguageCode.HU:
      return r'HU';
    case Enum$LanguageCode.HY:
      return r'HY';
    case Enum$LanguageCode.IA:
      return r'IA';
    case Enum$LanguageCode.ID:
      return r'ID';
    case Enum$LanguageCode.IG:
      return r'IG';
    case Enum$LanguageCode.II:
      return r'II';
    case Enum$LanguageCode.IS:
      return r'IS';
    case Enum$LanguageCode.IT:
      return r'IT';
    case Enum$LanguageCode.JA:
      return r'JA';
    case Enum$LanguageCode.JV:
      return r'JV';
    case Enum$LanguageCode.KA:
      return r'KA';
    case Enum$LanguageCode.KI:
      return r'KI';
    case Enum$LanguageCode.KK:
      return r'KK';
    case Enum$LanguageCode.KL:
      return r'KL';
    case Enum$LanguageCode.KM:
      return r'KM';
    case Enum$LanguageCode.KN:
      return r'KN';
    case Enum$LanguageCode.KO:
      return r'KO';
    case Enum$LanguageCode.KS:
      return r'KS';
    case Enum$LanguageCode.KU:
      return r'KU';
    case Enum$LanguageCode.KW:
      return r'KW';
    case Enum$LanguageCode.KY:
      return r'KY';
    case Enum$LanguageCode.LB:
      return r'LB';
    case Enum$LanguageCode.LG:
      return r'LG';
    case Enum$LanguageCode.LN:
      return r'LN';
    case Enum$LanguageCode.LO:
      return r'LO';
    case Enum$LanguageCode.LT:
      return r'LT';
    case Enum$LanguageCode.LU:
      return r'LU';
    case Enum$LanguageCode.LV:
      return r'LV';
    case Enum$LanguageCode.MG:
      return r'MG';
    case Enum$LanguageCode.MI:
      return r'MI';
    case Enum$LanguageCode.MK:
      return r'MK';
    case Enum$LanguageCode.ML:
      return r'ML';
    case Enum$LanguageCode.MN:
      return r'MN';
    case Enum$LanguageCode.MR:
      return r'MR';
    case Enum$LanguageCode.MS:
      return r'MS';
    case Enum$LanguageCode.MT:
      return r'MT';
    case Enum$LanguageCode.MY:
      return r'MY';
    case Enum$LanguageCode.NB:
      return r'NB';
    case Enum$LanguageCode.ND:
      return r'ND';
    case Enum$LanguageCode.NE:
      return r'NE';
    case Enum$LanguageCode.NL:
      return r'NL';
    case Enum$LanguageCode.NN:
      return r'NN';
    case Enum$LanguageCode.NO:
      return r'NO';
    case Enum$LanguageCode.OM:
      return r'OM';
    case Enum$LanguageCode.OR:
      return r'OR';
    case Enum$LanguageCode.OS:
      return r'OS';
    case Enum$LanguageCode.PA:
      return r'PA';
    case Enum$LanguageCode.PL:
      return r'PL';
    case Enum$LanguageCode.PS:
      return r'PS';
    case Enum$LanguageCode.PT_BR:
      return r'PT_BR';
    case Enum$LanguageCode.PT_PT:
      return r'PT_PT';
    case Enum$LanguageCode.QU:
      return r'QU';
    case Enum$LanguageCode.RM:
      return r'RM';
    case Enum$LanguageCode.RN:
      return r'RN';
    case Enum$LanguageCode.RO:
      return r'RO';
    case Enum$LanguageCode.RU:
      return r'RU';
    case Enum$LanguageCode.RW:
      return r'RW';
    case Enum$LanguageCode.SA:
      return r'SA';
    case Enum$LanguageCode.SC:
      return r'SC';
    case Enum$LanguageCode.SD:
      return r'SD';
    case Enum$LanguageCode.SE:
      return r'SE';
    case Enum$LanguageCode.SG:
      return r'SG';
    case Enum$LanguageCode.SI:
      return r'SI';
    case Enum$LanguageCode.SK:
      return r'SK';
    case Enum$LanguageCode.SL:
      return r'SL';
    case Enum$LanguageCode.SN:
      return r'SN';
    case Enum$LanguageCode.SO:
      return r'SO';
    case Enum$LanguageCode.SQ:
      return r'SQ';
    case Enum$LanguageCode.SR:
      return r'SR';
    case Enum$LanguageCode.SU:
      return r'SU';
    case Enum$LanguageCode.SV:
      return r'SV';
    case Enum$LanguageCode.SW:
      return r'SW';
    case Enum$LanguageCode.TA:
      return r'TA';
    case Enum$LanguageCode.TE:
      return r'TE';
    case Enum$LanguageCode.TG:
      return r'TG';
    case Enum$LanguageCode.TH:
      return r'TH';
    case Enum$LanguageCode.TI:
      return r'TI';
    case Enum$LanguageCode.TK:
      return r'TK';
    case Enum$LanguageCode.TO:
      return r'TO';
    case Enum$LanguageCode.TR:
      return r'TR';
    case Enum$LanguageCode.TT:
      return r'TT';
    case Enum$LanguageCode.UG:
      return r'UG';
    case Enum$LanguageCode.UK:
      return r'UK';
    case Enum$LanguageCode.UR:
      return r'UR';
    case Enum$LanguageCode.UZ:
      return r'UZ';
    case Enum$LanguageCode.VI:
      return r'VI';
    case Enum$LanguageCode.WO:
      return r'WO';
    case Enum$LanguageCode.XH:
      return r'XH';
    case Enum$LanguageCode.YI:
      return r'YI';
    case Enum$LanguageCode.YO:
      return r'YO';
    case Enum$LanguageCode.ZH_CN:
      return r'ZH_CN';
    case Enum$LanguageCode.ZH_TW:
      return r'ZH_TW';
    case Enum$LanguageCode.ZU:
      return r'ZU';
    case Enum$LanguageCode.ZH:
      return r'ZH';
    case Enum$LanguageCode.PT:
      return r'PT';
    case Enum$LanguageCode.CU:
      return r'CU';
    case Enum$LanguageCode.VO:
      return r'VO';
    case Enum$LanguageCode.LA:
      return r'LA';
    case Enum$LanguageCode.SH:
      return r'SH';
    case Enum$LanguageCode.MO:
      return r'MO';
    case Enum$LanguageCode.$unknown:
      return r'$unknown';
  }
}

Enum$LanguageCode fromJson$Enum$LanguageCode(String value) {
  switch (value) {
    case r'AF':
      return Enum$LanguageCode.AF;
    case r'AK':
      return Enum$LanguageCode.AK;
    case r'AM':
      return Enum$LanguageCode.AM;
    case r'AR':
      return Enum$LanguageCode.AR;
    case r'AS':
      return Enum$LanguageCode.AS;
    case r'AZ':
      return Enum$LanguageCode.AZ;
    case r'BE':
      return Enum$LanguageCode.BE;
    case r'BG':
      return Enum$LanguageCode.BG;
    case r'BM':
      return Enum$LanguageCode.BM;
    case r'BN':
      return Enum$LanguageCode.BN;
    case r'BO':
      return Enum$LanguageCode.BO;
    case r'BR':
      return Enum$LanguageCode.BR;
    case r'BS':
      return Enum$LanguageCode.BS;
    case r'CA':
      return Enum$LanguageCode.CA;
    case r'CE':
      return Enum$LanguageCode.CE;
    case r'CKB':
      return Enum$LanguageCode.CKB;
    case r'CS':
      return Enum$LanguageCode.CS;
    case r'CY':
      return Enum$LanguageCode.CY;
    case r'DA':
      return Enum$LanguageCode.DA;
    case r'DE':
      return Enum$LanguageCode.DE;
    case r'DZ':
      return Enum$LanguageCode.DZ;
    case r'EE':
      return Enum$LanguageCode.EE;
    case r'EL':
      return Enum$LanguageCode.EL;
    case r'EN':
      return Enum$LanguageCode.EN;
    case r'EO':
      return Enum$LanguageCode.EO;
    case r'ES':
      return Enum$LanguageCode.ES;
    case r'ET':
      return Enum$LanguageCode.ET;
    case r'EU':
      return Enum$LanguageCode.EU;
    case r'FA':
      return Enum$LanguageCode.FA;
    case r'FF':
      return Enum$LanguageCode.FF;
    case r'FI':
      return Enum$LanguageCode.FI;
    case r'FIL':
      return Enum$LanguageCode.FIL;
    case r'FO':
      return Enum$LanguageCode.FO;
    case r'FR':
      return Enum$LanguageCode.FR;
    case r'FY':
      return Enum$LanguageCode.FY;
    case r'GA':
      return Enum$LanguageCode.GA;
    case r'GD':
      return Enum$LanguageCode.GD;
    case r'GL':
      return Enum$LanguageCode.GL;
    case r'GU':
      return Enum$LanguageCode.GU;
    case r'GV':
      return Enum$LanguageCode.GV;
    case r'HA':
      return Enum$LanguageCode.HA;
    case r'HE':
      return Enum$LanguageCode.HE;
    case r'HI':
      return Enum$LanguageCode.HI;
    case r'HR':
      return Enum$LanguageCode.HR;
    case r'HU':
      return Enum$LanguageCode.HU;
    case r'HY':
      return Enum$LanguageCode.HY;
    case r'IA':
      return Enum$LanguageCode.IA;
    case r'ID':
      return Enum$LanguageCode.ID;
    case r'IG':
      return Enum$LanguageCode.IG;
    case r'II':
      return Enum$LanguageCode.II;
    case r'IS':
      return Enum$LanguageCode.IS;
    case r'IT':
      return Enum$LanguageCode.IT;
    case r'JA':
      return Enum$LanguageCode.JA;
    case r'JV':
      return Enum$LanguageCode.JV;
    case r'KA':
      return Enum$LanguageCode.KA;
    case r'KI':
      return Enum$LanguageCode.KI;
    case r'KK':
      return Enum$LanguageCode.KK;
    case r'KL':
      return Enum$LanguageCode.KL;
    case r'KM':
      return Enum$LanguageCode.KM;
    case r'KN':
      return Enum$LanguageCode.KN;
    case r'KO':
      return Enum$LanguageCode.KO;
    case r'KS':
      return Enum$LanguageCode.KS;
    case r'KU':
      return Enum$LanguageCode.KU;
    case r'KW':
      return Enum$LanguageCode.KW;
    case r'KY':
      return Enum$LanguageCode.KY;
    case r'LB':
      return Enum$LanguageCode.LB;
    case r'LG':
      return Enum$LanguageCode.LG;
    case r'LN':
      return Enum$LanguageCode.LN;
    case r'LO':
      return Enum$LanguageCode.LO;
    case r'LT':
      return Enum$LanguageCode.LT;
    case r'LU':
      return Enum$LanguageCode.LU;
    case r'LV':
      return Enum$LanguageCode.LV;
    case r'MG':
      return Enum$LanguageCode.MG;
    case r'MI':
      return Enum$LanguageCode.MI;
    case r'MK':
      return Enum$LanguageCode.MK;
    case r'ML':
      return Enum$LanguageCode.ML;
    case r'MN':
      return Enum$LanguageCode.MN;
    case r'MR':
      return Enum$LanguageCode.MR;
    case r'MS':
      return Enum$LanguageCode.MS;
    case r'MT':
      return Enum$LanguageCode.MT;
    case r'MY':
      return Enum$LanguageCode.MY;
    case r'NB':
      return Enum$LanguageCode.NB;
    case r'ND':
      return Enum$LanguageCode.ND;
    case r'NE':
      return Enum$LanguageCode.NE;
    case r'NL':
      return Enum$LanguageCode.NL;
    case r'NN':
      return Enum$LanguageCode.NN;
    case r'NO':
      return Enum$LanguageCode.NO;
    case r'OM':
      return Enum$LanguageCode.OM;
    case r'OR':
      return Enum$LanguageCode.OR;
    case r'OS':
      return Enum$LanguageCode.OS;
    case r'PA':
      return Enum$LanguageCode.PA;
    case r'PL':
      return Enum$LanguageCode.PL;
    case r'PS':
      return Enum$LanguageCode.PS;
    case r'PT_BR':
      return Enum$LanguageCode.PT_BR;
    case r'PT_PT':
      return Enum$LanguageCode.PT_PT;
    case r'QU':
      return Enum$LanguageCode.QU;
    case r'RM':
      return Enum$LanguageCode.RM;
    case r'RN':
      return Enum$LanguageCode.RN;
    case r'RO':
      return Enum$LanguageCode.RO;
    case r'RU':
      return Enum$LanguageCode.RU;
    case r'RW':
      return Enum$LanguageCode.RW;
    case r'SA':
      return Enum$LanguageCode.SA;
    case r'SC':
      return Enum$LanguageCode.SC;
    case r'SD':
      return Enum$LanguageCode.SD;
    case r'SE':
      return Enum$LanguageCode.SE;
    case r'SG':
      return Enum$LanguageCode.SG;
    case r'SI':
      return Enum$LanguageCode.SI;
    case r'SK':
      return Enum$LanguageCode.SK;
    case r'SL':
      return Enum$LanguageCode.SL;
    case r'SN':
      return Enum$LanguageCode.SN;
    case r'SO':
      return Enum$LanguageCode.SO;
    case r'SQ':
      return Enum$LanguageCode.SQ;
    case r'SR':
      return Enum$LanguageCode.SR;
    case r'SU':
      return Enum$LanguageCode.SU;
    case r'SV':
      return Enum$LanguageCode.SV;
    case r'SW':
      return Enum$LanguageCode.SW;
    case r'TA':
      return Enum$LanguageCode.TA;
    case r'TE':
      return Enum$LanguageCode.TE;
    case r'TG':
      return Enum$LanguageCode.TG;
    case r'TH':
      return Enum$LanguageCode.TH;
    case r'TI':
      return Enum$LanguageCode.TI;
    case r'TK':
      return Enum$LanguageCode.TK;
    case r'TO':
      return Enum$LanguageCode.TO;
    case r'TR':
      return Enum$LanguageCode.TR;
    case r'TT':
      return Enum$LanguageCode.TT;
    case r'UG':
      return Enum$LanguageCode.UG;
    case r'UK':
      return Enum$LanguageCode.UK;
    case r'UR':
      return Enum$LanguageCode.UR;
    case r'UZ':
      return Enum$LanguageCode.UZ;
    case r'VI':
      return Enum$LanguageCode.VI;
    case r'WO':
      return Enum$LanguageCode.WO;
    case r'XH':
      return Enum$LanguageCode.XH;
    case r'YI':
      return Enum$LanguageCode.YI;
    case r'YO':
      return Enum$LanguageCode.YO;
    case r'ZH_CN':
      return Enum$LanguageCode.ZH_CN;
    case r'ZH_TW':
      return Enum$LanguageCode.ZH_TW;
    case r'ZU':
      return Enum$LanguageCode.ZU;
    case r'ZH':
      return Enum$LanguageCode.ZH;
    case r'PT':
      return Enum$LanguageCode.PT;
    case r'CU':
      return Enum$LanguageCode.CU;
    case r'VO':
      return Enum$LanguageCode.VO;
    case r'LA':
      return Enum$LanguageCode.LA;
    case r'SH':
      return Enum$LanguageCode.SH;
    case r'MO':
      return Enum$LanguageCode.MO;
    default:
      return Enum$LanguageCode.$unknown;
  }
}

enum Enum$LocationSortKeys { ID, NAME, CITY, DISTANCE, $unknown }

String toJson$Enum$LocationSortKeys(Enum$LocationSortKeys e) {
  switch (e) {
    case Enum$LocationSortKeys.ID:
      return r'ID';
    case Enum$LocationSortKeys.NAME:
      return r'NAME';
    case Enum$LocationSortKeys.CITY:
      return r'CITY';
    case Enum$LocationSortKeys.DISTANCE:
      return r'DISTANCE';
    case Enum$LocationSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$LocationSortKeys fromJson$Enum$LocationSortKeys(String value) {
  switch (value) {
    case r'ID':
      return Enum$LocationSortKeys.ID;
    case r'NAME':
      return Enum$LocationSortKeys.NAME;
    case r'CITY':
      return Enum$LocationSortKeys.CITY;
    case r'DISTANCE':
      return Enum$LocationSortKeys.DISTANCE;
    default:
      return Enum$LocationSortKeys.$unknown;
  }
}

enum Enum$MediaContentType { EXTERNAL_VIDEO, IMAGE, MODEL_3D, VIDEO, $unknown }

String toJson$Enum$MediaContentType(Enum$MediaContentType e) {
  switch (e) {
    case Enum$MediaContentType.EXTERNAL_VIDEO:
      return r'EXTERNAL_VIDEO';
    case Enum$MediaContentType.IMAGE:
      return r'IMAGE';
    case Enum$MediaContentType.MODEL_3D:
      return r'MODEL_3D';
    case Enum$MediaContentType.VIDEO:
      return r'VIDEO';
    case Enum$MediaContentType.$unknown:
      return r'$unknown';
  }
}

Enum$MediaContentType fromJson$Enum$MediaContentType(String value) {
  switch (value) {
    case r'EXTERNAL_VIDEO':
      return Enum$MediaContentType.EXTERNAL_VIDEO;
    case r'IMAGE':
      return Enum$MediaContentType.IMAGE;
    case r'MODEL_3D':
      return Enum$MediaContentType.MODEL_3D;
    case r'VIDEO':
      return Enum$MediaContentType.VIDEO;
    default:
      return Enum$MediaContentType.$unknown;
  }
}

enum Enum$MediaHost { YOUTUBE, VIMEO, $unknown }

String toJson$Enum$MediaHost(Enum$MediaHost e) {
  switch (e) {
    case Enum$MediaHost.YOUTUBE:
      return r'YOUTUBE';
    case Enum$MediaHost.VIMEO:
      return r'VIMEO';
    case Enum$MediaHost.$unknown:
      return r'$unknown';
  }
}

Enum$MediaHost fromJson$Enum$MediaHost(String value) {
  switch (value) {
    case r'YOUTUBE':
      return Enum$MediaHost.YOUTUBE;
    case r'VIMEO':
      return Enum$MediaHost.VIMEO;
    default:
      return Enum$MediaHost.$unknown;
  }
}

enum Enum$MediaPresentationFormat { MODEL_VIEWER, IMAGE, $unknown }

String toJson$Enum$MediaPresentationFormat(Enum$MediaPresentationFormat e) {
  switch (e) {
    case Enum$MediaPresentationFormat.MODEL_VIEWER:
      return r'MODEL_VIEWER';
    case Enum$MediaPresentationFormat.IMAGE:
      return r'IMAGE';
    case Enum$MediaPresentationFormat.$unknown:
      return r'$unknown';
  }
}

Enum$MediaPresentationFormat fromJson$Enum$MediaPresentationFormat(
    String value) {
  switch (value) {
    case r'MODEL_VIEWER':
      return Enum$MediaPresentationFormat.MODEL_VIEWER;
    case r'IMAGE':
      return Enum$MediaPresentationFormat.IMAGE;
    default:
      return Enum$MediaPresentationFormat.$unknown;
  }
}

enum Enum$MenuItemType {
  FRONTPAGE,
  COLLECTION,
  COLLECTIONS,
  PRODUCT,
  CATALOG,
  PAGE,
  BLOG,
  ARTICLE,
  SEARCH,
  SHOP_POLICY,
  HTTP,
  $unknown
}

String toJson$Enum$MenuItemType(Enum$MenuItemType e) {
  switch (e) {
    case Enum$MenuItemType.FRONTPAGE:
      return r'FRONTPAGE';
    case Enum$MenuItemType.COLLECTION:
      return r'COLLECTION';
    case Enum$MenuItemType.COLLECTIONS:
      return r'COLLECTIONS';
    case Enum$MenuItemType.PRODUCT:
      return r'PRODUCT';
    case Enum$MenuItemType.CATALOG:
      return r'CATALOG';
    case Enum$MenuItemType.PAGE:
      return r'PAGE';
    case Enum$MenuItemType.BLOG:
      return r'BLOG';
    case Enum$MenuItemType.ARTICLE:
      return r'ARTICLE';
    case Enum$MenuItemType.SEARCH:
      return r'SEARCH';
    case Enum$MenuItemType.SHOP_POLICY:
      return r'SHOP_POLICY';
    case Enum$MenuItemType.HTTP:
      return r'HTTP';
    case Enum$MenuItemType.$unknown:
      return r'$unknown';
  }
}

Enum$MenuItemType fromJson$Enum$MenuItemType(String value) {
  switch (value) {
    case r'FRONTPAGE':
      return Enum$MenuItemType.FRONTPAGE;
    case r'COLLECTION':
      return Enum$MenuItemType.COLLECTION;
    case r'COLLECTIONS':
      return Enum$MenuItemType.COLLECTIONS;
    case r'PRODUCT':
      return Enum$MenuItemType.PRODUCT;
    case r'CATALOG':
      return Enum$MenuItemType.CATALOG;
    case r'PAGE':
      return Enum$MenuItemType.PAGE;
    case r'BLOG':
      return Enum$MenuItemType.BLOG;
    case r'ARTICLE':
      return Enum$MenuItemType.ARTICLE;
    case r'SEARCH':
      return Enum$MenuItemType.SEARCH;
    case r'SHOP_POLICY':
      return Enum$MenuItemType.SHOP_POLICY;
    case r'HTTP':
      return Enum$MenuItemType.HTTP;
    default:
      return Enum$MenuItemType.$unknown;
  }
}

enum Enum$MetafieldDeleteErrorCode {
  INVALID_OWNER,
  METAFIELD_DOES_NOT_EXIST,
  $unknown
}

String toJson$Enum$MetafieldDeleteErrorCode(Enum$MetafieldDeleteErrorCode e) {
  switch (e) {
    case Enum$MetafieldDeleteErrorCode.INVALID_OWNER:
      return r'INVALID_OWNER';
    case Enum$MetafieldDeleteErrorCode.METAFIELD_DOES_NOT_EXIST:
      return r'METAFIELD_DOES_NOT_EXIST';
    case Enum$MetafieldDeleteErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$MetafieldDeleteErrorCode fromJson$Enum$MetafieldDeleteErrorCode(
    String value) {
  switch (value) {
    case r'INVALID_OWNER':
      return Enum$MetafieldDeleteErrorCode.INVALID_OWNER;
    case r'METAFIELD_DOES_NOT_EXIST':
      return Enum$MetafieldDeleteErrorCode.METAFIELD_DOES_NOT_EXIST;
    default:
      return Enum$MetafieldDeleteErrorCode.$unknown;
  }
}

enum Enum$MetafieldsSetUserErrorCode {
  BLANK,
  INCLUSION,
  LESS_THAN_OR_EQUAL_TO,
  PRESENT,
  TOO_SHORT,
  TOO_LONG,
  INVALID_OWNER,
  INVALID_VALUE,
  INVALID_TYPE,
  $unknown
}

String toJson$Enum$MetafieldsSetUserErrorCode(
    Enum$MetafieldsSetUserErrorCode e) {
  switch (e) {
    case Enum$MetafieldsSetUserErrorCode.BLANK:
      return r'BLANK';
    case Enum$MetafieldsSetUserErrorCode.INCLUSION:
      return r'INCLUSION';
    case Enum$MetafieldsSetUserErrorCode.LESS_THAN_OR_EQUAL_TO:
      return r'LESS_THAN_OR_EQUAL_TO';
    case Enum$MetafieldsSetUserErrorCode.PRESENT:
      return r'PRESENT';
    case Enum$MetafieldsSetUserErrorCode.TOO_SHORT:
      return r'TOO_SHORT';
    case Enum$MetafieldsSetUserErrorCode.TOO_LONG:
      return r'TOO_LONG';
    case Enum$MetafieldsSetUserErrorCode.INVALID_OWNER:
      return r'INVALID_OWNER';
    case Enum$MetafieldsSetUserErrorCode.INVALID_VALUE:
      return r'INVALID_VALUE';
    case Enum$MetafieldsSetUserErrorCode.INVALID_TYPE:
      return r'INVALID_TYPE';
    case Enum$MetafieldsSetUserErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$MetafieldsSetUserErrorCode fromJson$Enum$MetafieldsSetUserErrorCode(
    String value) {
  switch (value) {
    case r'BLANK':
      return Enum$MetafieldsSetUserErrorCode.BLANK;
    case r'INCLUSION':
      return Enum$MetafieldsSetUserErrorCode.INCLUSION;
    case r'LESS_THAN_OR_EQUAL_TO':
      return Enum$MetafieldsSetUserErrorCode.LESS_THAN_OR_EQUAL_TO;
    case r'PRESENT':
      return Enum$MetafieldsSetUserErrorCode.PRESENT;
    case r'TOO_SHORT':
      return Enum$MetafieldsSetUserErrorCode.TOO_SHORT;
    case r'TOO_LONG':
      return Enum$MetafieldsSetUserErrorCode.TOO_LONG;
    case r'INVALID_OWNER':
      return Enum$MetafieldsSetUserErrorCode.INVALID_OWNER;
    case r'INVALID_VALUE':
      return Enum$MetafieldsSetUserErrorCode.INVALID_VALUE;
    case r'INVALID_TYPE':
      return Enum$MetafieldsSetUserErrorCode.INVALID_TYPE;
    default:
      return Enum$MetafieldsSetUserErrorCode.$unknown;
  }
}

enum Enum$OrderCancelReason {
  CUSTOMER,
  DECLINED,
  FRAUD,
  INVENTORY,
  STAFF,
  OTHER,
  $unknown
}

String toJson$Enum$OrderCancelReason(Enum$OrderCancelReason e) {
  switch (e) {
    case Enum$OrderCancelReason.CUSTOMER:
      return r'CUSTOMER';
    case Enum$OrderCancelReason.DECLINED:
      return r'DECLINED';
    case Enum$OrderCancelReason.FRAUD:
      return r'FRAUD';
    case Enum$OrderCancelReason.INVENTORY:
      return r'INVENTORY';
    case Enum$OrderCancelReason.STAFF:
      return r'STAFF';
    case Enum$OrderCancelReason.OTHER:
      return r'OTHER';
    case Enum$OrderCancelReason.$unknown:
      return r'$unknown';
  }
}

Enum$OrderCancelReason fromJson$Enum$OrderCancelReason(String value) {
  switch (value) {
    case r'CUSTOMER':
      return Enum$OrderCancelReason.CUSTOMER;
    case r'DECLINED':
      return Enum$OrderCancelReason.DECLINED;
    case r'FRAUD':
      return Enum$OrderCancelReason.FRAUD;
    case r'INVENTORY':
      return Enum$OrderCancelReason.INVENTORY;
    case r'STAFF':
      return Enum$OrderCancelReason.STAFF;
    case r'OTHER':
      return Enum$OrderCancelReason.OTHER;
    default:
      return Enum$OrderCancelReason.$unknown;
  }
}

enum Enum$OrderFinancialStatus {
  PENDING,
  AUTHORIZED,
  PARTIALLY_PAID,
  PARTIALLY_REFUNDED,
  VOIDED,
  PAID,
  REFUNDED,
  $unknown
}

String toJson$Enum$OrderFinancialStatus(Enum$OrderFinancialStatus e) {
  switch (e) {
    case Enum$OrderFinancialStatus.PENDING:
      return r'PENDING';
    case Enum$OrderFinancialStatus.AUTHORIZED:
      return r'AUTHORIZED';
    case Enum$OrderFinancialStatus.PARTIALLY_PAID:
      return r'PARTIALLY_PAID';
    case Enum$OrderFinancialStatus.PARTIALLY_REFUNDED:
      return r'PARTIALLY_REFUNDED';
    case Enum$OrderFinancialStatus.VOIDED:
      return r'VOIDED';
    case Enum$OrderFinancialStatus.PAID:
      return r'PAID';
    case Enum$OrderFinancialStatus.REFUNDED:
      return r'REFUNDED';
    case Enum$OrderFinancialStatus.$unknown:
      return r'$unknown';
  }
}

Enum$OrderFinancialStatus fromJson$Enum$OrderFinancialStatus(String value) {
  switch (value) {
    case r'PENDING':
      return Enum$OrderFinancialStatus.PENDING;
    case r'AUTHORIZED':
      return Enum$OrderFinancialStatus.AUTHORIZED;
    case r'PARTIALLY_PAID':
      return Enum$OrderFinancialStatus.PARTIALLY_PAID;
    case r'PARTIALLY_REFUNDED':
      return Enum$OrderFinancialStatus.PARTIALLY_REFUNDED;
    case r'VOIDED':
      return Enum$OrderFinancialStatus.VOIDED;
    case r'PAID':
      return Enum$OrderFinancialStatus.PAID;
    case r'REFUNDED':
      return Enum$OrderFinancialStatus.REFUNDED;
    default:
      return Enum$OrderFinancialStatus.$unknown;
  }
}

enum Enum$OrderFulfillmentStatus {
  UNFULFILLED,
  PARTIALLY_FULFILLED,
  FULFILLED,
  RESTOCKED,
  PENDING_FULFILLMENT,
  OPEN,
  IN_PROGRESS,
  ON_HOLD,
  SCHEDULED,
  $unknown
}

String toJson$Enum$OrderFulfillmentStatus(Enum$OrderFulfillmentStatus e) {
  switch (e) {
    case Enum$OrderFulfillmentStatus.UNFULFILLED:
      return r'UNFULFILLED';
    case Enum$OrderFulfillmentStatus.PARTIALLY_FULFILLED:
      return r'PARTIALLY_FULFILLED';
    case Enum$OrderFulfillmentStatus.FULFILLED:
      return r'FULFILLED';
    case Enum$OrderFulfillmentStatus.RESTOCKED:
      return r'RESTOCKED';
    case Enum$OrderFulfillmentStatus.PENDING_FULFILLMENT:
      return r'PENDING_FULFILLMENT';
    case Enum$OrderFulfillmentStatus.OPEN:
      return r'OPEN';
    case Enum$OrderFulfillmentStatus.IN_PROGRESS:
      return r'IN_PROGRESS';
    case Enum$OrderFulfillmentStatus.ON_HOLD:
      return r'ON_HOLD';
    case Enum$OrderFulfillmentStatus.SCHEDULED:
      return r'SCHEDULED';
    case Enum$OrderFulfillmentStatus.$unknown:
      return r'$unknown';
  }
}

Enum$OrderFulfillmentStatus fromJson$Enum$OrderFulfillmentStatus(String value) {
  switch (value) {
    case r'UNFULFILLED':
      return Enum$OrderFulfillmentStatus.UNFULFILLED;
    case r'PARTIALLY_FULFILLED':
      return Enum$OrderFulfillmentStatus.PARTIALLY_FULFILLED;
    case r'FULFILLED':
      return Enum$OrderFulfillmentStatus.FULFILLED;
    case r'RESTOCKED':
      return Enum$OrderFulfillmentStatus.RESTOCKED;
    case r'PENDING_FULFILLMENT':
      return Enum$OrderFulfillmentStatus.PENDING_FULFILLMENT;
    case r'OPEN':
      return Enum$OrderFulfillmentStatus.OPEN;
    case r'IN_PROGRESS':
      return Enum$OrderFulfillmentStatus.IN_PROGRESS;
    case r'ON_HOLD':
      return Enum$OrderFulfillmentStatus.ON_HOLD;
    case r'SCHEDULED':
      return Enum$OrderFulfillmentStatus.SCHEDULED;
    default:
      return Enum$OrderFulfillmentStatus.$unknown;
  }
}

enum Enum$OrderSortKeys { PROCESSED_AT, TOTAL_PRICE, ID, RELEVANCE, $unknown }

String toJson$Enum$OrderSortKeys(Enum$OrderSortKeys e) {
  switch (e) {
    case Enum$OrderSortKeys.PROCESSED_AT:
      return r'PROCESSED_AT';
    case Enum$OrderSortKeys.TOTAL_PRICE:
      return r'TOTAL_PRICE';
    case Enum$OrderSortKeys.ID:
      return r'ID';
    case Enum$OrderSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$OrderSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$OrderSortKeys fromJson$Enum$OrderSortKeys(String value) {
  switch (value) {
    case r'PROCESSED_AT':
      return Enum$OrderSortKeys.PROCESSED_AT;
    case r'TOTAL_PRICE':
      return Enum$OrderSortKeys.TOTAL_PRICE;
    case r'ID':
      return Enum$OrderSortKeys.ID;
    case r'RELEVANCE':
      return Enum$OrderSortKeys.RELEVANCE;
    default:
      return Enum$OrderSortKeys.$unknown;
  }
}

enum Enum$PageSortKeys { TITLE, UPDATED_AT, ID, RELEVANCE, $unknown }

String toJson$Enum$PageSortKeys(Enum$PageSortKeys e) {
  switch (e) {
    case Enum$PageSortKeys.TITLE:
      return r'TITLE';
    case Enum$PageSortKeys.UPDATED_AT:
      return r'UPDATED_AT';
    case Enum$PageSortKeys.ID:
      return r'ID';
    case Enum$PageSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$PageSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$PageSortKeys fromJson$Enum$PageSortKeys(String value) {
  switch (value) {
    case r'TITLE':
      return Enum$PageSortKeys.TITLE;
    case r'UPDATED_AT':
      return Enum$PageSortKeys.UPDATED_AT;
    case r'ID':
      return Enum$PageSortKeys.ID;
    case r'RELEVANCE':
      return Enum$PageSortKeys.RELEVANCE;
    default:
      return Enum$PageSortKeys.$unknown;
  }
}

enum Enum$PaymentTokenType {
  APPLE_PAY,
  VAULT,
  SHOPIFY_PAY,
  GOOGLE_PAY,
  STRIPE_VAULT_TOKEN,
  $unknown
}

String toJson$Enum$PaymentTokenType(Enum$PaymentTokenType e) {
  switch (e) {
    case Enum$PaymentTokenType.APPLE_PAY:
      return r'APPLE_PAY';
    case Enum$PaymentTokenType.VAULT:
      return r'VAULT';
    case Enum$PaymentTokenType.SHOPIFY_PAY:
      return r'SHOPIFY_PAY';
    case Enum$PaymentTokenType.GOOGLE_PAY:
      return r'GOOGLE_PAY';
    case Enum$PaymentTokenType.STRIPE_VAULT_TOKEN:
      return r'STRIPE_VAULT_TOKEN';
    case Enum$PaymentTokenType.$unknown:
      return r'$unknown';
  }
}

Enum$PaymentTokenType fromJson$Enum$PaymentTokenType(String value) {
  switch (value) {
    case r'APPLE_PAY':
      return Enum$PaymentTokenType.APPLE_PAY;
    case r'VAULT':
      return Enum$PaymentTokenType.VAULT;
    case r'SHOPIFY_PAY':
      return Enum$PaymentTokenType.SHOPIFY_PAY;
    case r'GOOGLE_PAY':
      return Enum$PaymentTokenType.GOOGLE_PAY;
    case r'STRIPE_VAULT_TOKEN':
      return Enum$PaymentTokenType.STRIPE_VAULT_TOKEN;
    default:
      return Enum$PaymentTokenType.$unknown;
  }
}

enum Enum$PredictiveSearchLimitScope { ALL, EACH, $unknown }

String toJson$Enum$PredictiveSearchLimitScope(
    Enum$PredictiveSearchLimitScope e) {
  switch (e) {
    case Enum$PredictiveSearchLimitScope.ALL:
      return r'ALL';
    case Enum$PredictiveSearchLimitScope.EACH:
      return r'EACH';
    case Enum$PredictiveSearchLimitScope.$unknown:
      return r'$unknown';
  }
}

Enum$PredictiveSearchLimitScope fromJson$Enum$PredictiveSearchLimitScope(
    String value) {
  switch (value) {
    case r'ALL':
      return Enum$PredictiveSearchLimitScope.ALL;
    case r'EACH':
      return Enum$PredictiveSearchLimitScope.EACH;
    default:
      return Enum$PredictiveSearchLimitScope.$unknown;
  }
}

enum Enum$PredictiveSearchType {
  COLLECTION,
  PRODUCT,
  PAGE,
  ARTICLE,
  QUERY,
  $unknown
}

String toJson$Enum$PredictiveSearchType(Enum$PredictiveSearchType e) {
  switch (e) {
    case Enum$PredictiveSearchType.COLLECTION:
      return r'COLLECTION';
    case Enum$PredictiveSearchType.PRODUCT:
      return r'PRODUCT';
    case Enum$PredictiveSearchType.PAGE:
      return r'PAGE';
    case Enum$PredictiveSearchType.ARTICLE:
      return r'ARTICLE';
    case Enum$PredictiveSearchType.QUERY:
      return r'QUERY';
    case Enum$PredictiveSearchType.$unknown:
      return r'$unknown';
  }
}

Enum$PredictiveSearchType fromJson$Enum$PredictiveSearchType(String value) {
  switch (value) {
    case r'COLLECTION':
      return Enum$PredictiveSearchType.COLLECTION;
    case r'PRODUCT':
      return Enum$PredictiveSearchType.PRODUCT;
    case r'PAGE':
      return Enum$PredictiveSearchType.PAGE;
    case r'ARTICLE':
      return Enum$PredictiveSearchType.ARTICLE;
    case r'QUERY':
      return Enum$PredictiveSearchType.QUERY;
    default:
      return Enum$PredictiveSearchType.$unknown;
  }
}

enum Enum$ProductCollectionSortKeys {
  TITLE,
  PRICE,
  BEST_SELLING,
  CREATED,
  ID,
  MANUAL,
  COLLECTION_DEFAULT,
  RELEVANCE,
  $unknown
}

String toJson$Enum$ProductCollectionSortKeys(Enum$ProductCollectionSortKeys e) {
  switch (e) {
    case Enum$ProductCollectionSortKeys.TITLE:
      return r'TITLE';
    case Enum$ProductCollectionSortKeys.PRICE:
      return r'PRICE';
    case Enum$ProductCollectionSortKeys.BEST_SELLING:
      return r'BEST_SELLING';
    case Enum$ProductCollectionSortKeys.CREATED:
      return r'CREATED';
    case Enum$ProductCollectionSortKeys.ID:
      return r'ID';
    case Enum$ProductCollectionSortKeys.MANUAL:
      return r'MANUAL';
    case Enum$ProductCollectionSortKeys.COLLECTION_DEFAULT:
      return r'COLLECTION_DEFAULT';
    case Enum$ProductCollectionSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$ProductCollectionSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$ProductCollectionSortKeys fromJson$Enum$ProductCollectionSortKeys(
    String value) {
  switch (value) {
    case r'TITLE':
      return Enum$ProductCollectionSortKeys.TITLE;
    case r'PRICE':
      return Enum$ProductCollectionSortKeys.PRICE;
    case r'BEST_SELLING':
      return Enum$ProductCollectionSortKeys.BEST_SELLING;
    case r'CREATED':
      return Enum$ProductCollectionSortKeys.CREATED;
    case r'ID':
      return Enum$ProductCollectionSortKeys.ID;
    case r'MANUAL':
      return Enum$ProductCollectionSortKeys.MANUAL;
    case r'COLLECTION_DEFAULT':
      return Enum$ProductCollectionSortKeys.COLLECTION_DEFAULT;
    case r'RELEVANCE':
      return Enum$ProductCollectionSortKeys.RELEVANCE;
    default:
      return Enum$ProductCollectionSortKeys.$unknown;
  }
}

enum Enum$ProductImageSortKeys { CREATED_AT, POSITION, ID, RELEVANCE, $unknown }

String toJson$Enum$ProductImageSortKeys(Enum$ProductImageSortKeys e) {
  switch (e) {
    case Enum$ProductImageSortKeys.CREATED_AT:
      return r'CREATED_AT';
    case Enum$ProductImageSortKeys.POSITION:
      return r'POSITION';
    case Enum$ProductImageSortKeys.ID:
      return r'ID';
    case Enum$ProductImageSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$ProductImageSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$ProductImageSortKeys fromJson$Enum$ProductImageSortKeys(String value) {
  switch (value) {
    case r'CREATED_AT':
      return Enum$ProductImageSortKeys.CREATED_AT;
    case r'POSITION':
      return Enum$ProductImageSortKeys.POSITION;
    case r'ID':
      return Enum$ProductImageSortKeys.ID;
    case r'RELEVANCE':
      return Enum$ProductImageSortKeys.RELEVANCE;
    default:
      return Enum$ProductImageSortKeys.$unknown;
  }
}

enum Enum$ProductMediaSortKeys { POSITION, ID, RELEVANCE, $unknown }

String toJson$Enum$ProductMediaSortKeys(Enum$ProductMediaSortKeys e) {
  switch (e) {
    case Enum$ProductMediaSortKeys.POSITION:
      return r'POSITION';
    case Enum$ProductMediaSortKeys.ID:
      return r'ID';
    case Enum$ProductMediaSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$ProductMediaSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$ProductMediaSortKeys fromJson$Enum$ProductMediaSortKeys(String value) {
  switch (value) {
    case r'POSITION':
      return Enum$ProductMediaSortKeys.POSITION;
    case r'ID':
      return Enum$ProductMediaSortKeys.ID;
    case r'RELEVANCE':
      return Enum$ProductMediaSortKeys.RELEVANCE;
    default:
      return Enum$ProductMediaSortKeys.$unknown;
  }
}

enum Enum$ProductRecommendationIntent { RELATED, COMPLEMENTARY, $unknown }

String toJson$Enum$ProductRecommendationIntent(
    Enum$ProductRecommendationIntent e) {
  switch (e) {
    case Enum$ProductRecommendationIntent.RELATED:
      return r'RELATED';
    case Enum$ProductRecommendationIntent.COMPLEMENTARY:
      return r'COMPLEMENTARY';
    case Enum$ProductRecommendationIntent.$unknown:
      return r'$unknown';
  }
}

Enum$ProductRecommendationIntent fromJson$Enum$ProductRecommendationIntent(
    String value) {
  switch (value) {
    case r'RELATED':
      return Enum$ProductRecommendationIntent.RELATED;
    case r'COMPLEMENTARY':
      return Enum$ProductRecommendationIntent.COMPLEMENTARY;
    default:
      return Enum$ProductRecommendationIntent.$unknown;
  }
}

enum Enum$ProductSortKeys {
  TITLE,
  PRODUCT_TYPE,
  VENDOR,
  UPDATED_AT,
  CREATED_AT,
  BEST_SELLING,
  PRICE,
  ID,
  RELEVANCE,
  $unknown
}

String toJson$Enum$ProductSortKeys(Enum$ProductSortKeys e) {
  switch (e) {
    case Enum$ProductSortKeys.TITLE:
      return r'TITLE';
    case Enum$ProductSortKeys.PRODUCT_TYPE:
      return r'PRODUCT_TYPE';
    case Enum$ProductSortKeys.VENDOR:
      return r'VENDOR';
    case Enum$ProductSortKeys.UPDATED_AT:
      return r'UPDATED_AT';
    case Enum$ProductSortKeys.CREATED_AT:
      return r'CREATED_AT';
    case Enum$ProductSortKeys.BEST_SELLING:
      return r'BEST_SELLING';
    case Enum$ProductSortKeys.PRICE:
      return r'PRICE';
    case Enum$ProductSortKeys.ID:
      return r'ID';
    case Enum$ProductSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$ProductSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$ProductSortKeys fromJson$Enum$ProductSortKeys(String value) {
  switch (value) {
    case r'TITLE':
      return Enum$ProductSortKeys.TITLE;
    case r'PRODUCT_TYPE':
      return Enum$ProductSortKeys.PRODUCT_TYPE;
    case r'VENDOR':
      return Enum$ProductSortKeys.VENDOR;
    case r'UPDATED_AT':
      return Enum$ProductSortKeys.UPDATED_AT;
    case r'CREATED_AT':
      return Enum$ProductSortKeys.CREATED_AT;
    case r'BEST_SELLING':
      return Enum$ProductSortKeys.BEST_SELLING;
    case r'PRICE':
      return Enum$ProductSortKeys.PRICE;
    case r'ID':
      return Enum$ProductSortKeys.ID;
    case r'RELEVANCE':
      return Enum$ProductSortKeys.RELEVANCE;
    default:
      return Enum$ProductSortKeys.$unknown;
  }
}

enum Enum$ProductVariantSortKeys {
  TITLE,
  SKU,
  POSITION,
  ID,
  RELEVANCE,
  $unknown
}

String toJson$Enum$ProductVariantSortKeys(Enum$ProductVariantSortKeys e) {
  switch (e) {
    case Enum$ProductVariantSortKeys.TITLE:
      return r'TITLE';
    case Enum$ProductVariantSortKeys.SKU:
      return r'SKU';
    case Enum$ProductVariantSortKeys.POSITION:
      return r'POSITION';
    case Enum$ProductVariantSortKeys.ID:
      return r'ID';
    case Enum$ProductVariantSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$ProductVariantSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$ProductVariantSortKeys fromJson$Enum$ProductVariantSortKeys(String value) {
  switch (value) {
    case r'TITLE':
      return Enum$ProductVariantSortKeys.TITLE;
    case r'SKU':
      return Enum$ProductVariantSortKeys.SKU;
    case r'POSITION':
      return Enum$ProductVariantSortKeys.POSITION;
    case r'ID':
      return Enum$ProductVariantSortKeys.ID;
    case r'RELEVANCE':
      return Enum$ProductVariantSortKeys.RELEVANCE;
    default:
      return Enum$ProductVariantSortKeys.$unknown;
  }
}

enum Enum$SearchableField {
  AUTHOR,
  BODY,
  PRODUCT_TYPE,
  TAG,
  TITLE,
  VARIANTS_BARCODE,
  VARIANTS_SKU,
  VARIANTS_TITLE,
  VENDOR,
  $unknown
}

String toJson$Enum$SearchableField(Enum$SearchableField e) {
  switch (e) {
    case Enum$SearchableField.AUTHOR:
      return r'AUTHOR';
    case Enum$SearchableField.BODY:
      return r'BODY';
    case Enum$SearchableField.PRODUCT_TYPE:
      return r'PRODUCT_TYPE';
    case Enum$SearchableField.TAG:
      return r'TAG';
    case Enum$SearchableField.TITLE:
      return r'TITLE';
    case Enum$SearchableField.VARIANTS_BARCODE:
      return r'VARIANTS_BARCODE';
    case Enum$SearchableField.VARIANTS_SKU:
      return r'VARIANTS_SKU';
    case Enum$SearchableField.VARIANTS_TITLE:
      return r'VARIANTS_TITLE';
    case Enum$SearchableField.VENDOR:
      return r'VENDOR';
    case Enum$SearchableField.$unknown:
      return r'$unknown';
  }
}

Enum$SearchableField fromJson$Enum$SearchableField(String value) {
  switch (value) {
    case r'AUTHOR':
      return Enum$SearchableField.AUTHOR;
    case r'BODY':
      return Enum$SearchableField.BODY;
    case r'PRODUCT_TYPE':
      return Enum$SearchableField.PRODUCT_TYPE;
    case r'TAG':
      return Enum$SearchableField.TAG;
    case r'TITLE':
      return Enum$SearchableField.TITLE;
    case r'VARIANTS_BARCODE':
      return Enum$SearchableField.VARIANTS_BARCODE;
    case r'VARIANTS_SKU':
      return Enum$SearchableField.VARIANTS_SKU;
    case r'VARIANTS_TITLE':
      return Enum$SearchableField.VARIANTS_TITLE;
    case r'VENDOR':
      return Enum$SearchableField.VENDOR;
    default:
      return Enum$SearchableField.$unknown;
  }
}

enum Enum$SearchPrefixQueryType { LAST, NONE, $unknown }

String toJson$Enum$SearchPrefixQueryType(Enum$SearchPrefixQueryType e) {
  switch (e) {
    case Enum$SearchPrefixQueryType.LAST:
      return r'LAST';
    case Enum$SearchPrefixQueryType.NONE:
      return r'NONE';
    case Enum$SearchPrefixQueryType.$unknown:
      return r'$unknown';
  }
}

Enum$SearchPrefixQueryType fromJson$Enum$SearchPrefixQueryType(String value) {
  switch (value) {
    case r'LAST':
      return Enum$SearchPrefixQueryType.LAST;
    case r'NONE':
      return Enum$SearchPrefixQueryType.NONE;
    default:
      return Enum$SearchPrefixQueryType.$unknown;
  }
}

enum Enum$SearchSortKeys { PRICE, RELEVANCE, $unknown }

String toJson$Enum$SearchSortKeys(Enum$SearchSortKeys e) {
  switch (e) {
    case Enum$SearchSortKeys.PRICE:
      return r'PRICE';
    case Enum$SearchSortKeys.RELEVANCE:
      return r'RELEVANCE';
    case Enum$SearchSortKeys.$unknown:
      return r'$unknown';
  }
}

Enum$SearchSortKeys fromJson$Enum$SearchSortKeys(String value) {
  switch (value) {
    case r'PRICE':
      return Enum$SearchSortKeys.PRICE;
    case r'RELEVANCE':
      return Enum$SearchSortKeys.RELEVANCE;
    default:
      return Enum$SearchSortKeys.$unknown;
  }
}

enum Enum$SearchType { PRODUCT, PAGE, ARTICLE, $unknown }

String toJson$Enum$SearchType(Enum$SearchType e) {
  switch (e) {
    case Enum$SearchType.PRODUCT:
      return r'PRODUCT';
    case Enum$SearchType.PAGE:
      return r'PAGE';
    case Enum$SearchType.ARTICLE:
      return r'ARTICLE';
    case Enum$SearchType.$unknown:
      return r'$unknown';
  }
}

Enum$SearchType fromJson$Enum$SearchType(String value) {
  switch (value) {
    case r'PRODUCT':
      return Enum$SearchType.PRODUCT;
    case r'PAGE':
      return Enum$SearchType.PAGE;
    case r'ARTICLE':
      return Enum$SearchType.ARTICLE;
    default:
      return Enum$SearchType.$unknown;
  }
}

enum Enum$SearchUnavailableProductsType { SHOW, HIDE, LAST, $unknown }

String toJson$Enum$SearchUnavailableProductsType(
    Enum$SearchUnavailableProductsType e) {
  switch (e) {
    case Enum$SearchUnavailableProductsType.SHOW:
      return r'SHOW';
    case Enum$SearchUnavailableProductsType.HIDE:
      return r'HIDE';
    case Enum$SearchUnavailableProductsType.LAST:
      return r'LAST';
    case Enum$SearchUnavailableProductsType.$unknown:
      return r'$unknown';
  }
}

Enum$SearchUnavailableProductsType fromJson$Enum$SearchUnavailableProductsType(
    String value) {
  switch (value) {
    case r'SHOW':
      return Enum$SearchUnavailableProductsType.SHOW;
    case r'HIDE':
      return Enum$SearchUnavailableProductsType.HIDE;
    case r'LAST':
      return Enum$SearchUnavailableProductsType.LAST;
    default:
      return Enum$SearchUnavailableProductsType.$unknown;
  }
}

enum Enum$SellingPlanCheckoutChargeType { PERCENTAGE, PRICE, $unknown }

String toJson$Enum$SellingPlanCheckoutChargeType(
    Enum$SellingPlanCheckoutChargeType e) {
  switch (e) {
    case Enum$SellingPlanCheckoutChargeType.PERCENTAGE:
      return r'PERCENTAGE';
    case Enum$SellingPlanCheckoutChargeType.PRICE:
      return r'PRICE';
    case Enum$SellingPlanCheckoutChargeType.$unknown:
      return r'$unknown';
  }
}

Enum$SellingPlanCheckoutChargeType fromJson$Enum$SellingPlanCheckoutChargeType(
    String value) {
  switch (value) {
    case r'PERCENTAGE':
      return Enum$SellingPlanCheckoutChargeType.PERCENTAGE;
    case r'PRICE':
      return Enum$SellingPlanCheckoutChargeType.PRICE;
    default:
      return Enum$SellingPlanCheckoutChargeType.$unknown;
  }
}

enum Enum$SubmissionErrorCode {
  ERROR,
  NO_DELIVERY_GROUP_SELECTED,
  BUYER_IDENTITY_EMAIL_IS_INVALID,
  BUYER_IDENTITY_EMAIL_REQUIRED,
  BUYER_IDENTITY_PHONE_IS_INVALID,
  DELIVERY_ADDRESS1_INVALID,
  DELIVERY_ADDRESS1_REQUIRED,
  DELIVERY_ADDRESS1_TOO_LONG,
  DELIVERY_ADDRESS2_INVALID,
  DELIVERY_ADDRESS2_REQUIRED,
  DELIVERY_ADDRESS2_TOO_LONG,
  DELIVERY_CITY_INVALID,
  DELIVERY_CITY_REQUIRED,
  DELIVERY_CITY_TOO_LONG,
  DELIVERY_COMPANY_INVALID,
  DELIVERY_COMPANY_REQUIRED,
  DELIVERY_COMPANY_TOO_LONG,
  DELIVERY_COUNTRY_REQUIRED,
  DELIVERY_FIRST_NAME_INVALID,
  DELIVERY_FIRST_NAME_REQUIRED,
  DELIVERY_FIRST_NAME_TOO_LONG,
  DELIVERY_INVALID_POSTAL_CODE_FOR_COUNTRY,
  DELIVERY_INVALID_POSTAL_CODE_FOR_ZONE,
  DELIVERY_LAST_NAME_INVALID,
  DELIVERY_LAST_NAME_REQUIRED,
  DELIVERY_LAST_NAME_TOO_LONG,
  DELIVERY_NO_DELIVERY_AVAILABLE,
  DELIVERY_NO_DELIVERY_AVAILABLE_FOR_MERCHANDISE_LINE,
  DELIVERY_OPTIONS_PHONE_NUMBER_INVALID,
  DELIVERY_OPTIONS_PHONE_NUMBER_REQUIRED,
  DELIVERY_PHONE_NUMBER_INVALID,
  DELIVERY_PHONE_NUMBER_REQUIRED,
  DELIVERY_POSTAL_CODE_INVALID,
  DELIVERY_POSTAL_CODE_REQUIRED,
  DELIVERY_ZONE_NOT_FOUND,
  DELIVERY_ZONE_REQUIRED_FOR_COUNTRY,
  DELIVERY_ADDRESS_REQUIRED,
  MERCHANDISE_NOT_APPLICABLE,
  MERCHANDISE_LINE_LIMIT_REACHED,
  MERCHANDISE_NOT_ENOUGH_STOCK_AVAILABLE,
  MERCHANDISE_OUT_OF_STOCK,
  MERCHANDISE_PRODUCT_NOT_PUBLISHED,
  PAYMENTS_ADDRESS1_INVALID,
  PAYMENTS_ADDRESS1_REQUIRED,
  PAYMENTS_ADDRESS1_TOO_LONG,
  PAYMENTS_ADDRESS2_INVALID,
  PAYMENTS_ADDRESS2_REQUIRED,
  PAYMENTS_ADDRESS2_TOO_LONG,
  PAYMENTS_CITY_INVALID,
  PAYMENTS_CITY_REQUIRED,
  PAYMENTS_CITY_TOO_LONG,
  PAYMENTS_COMPANY_INVALID,
  PAYMENTS_COMPANY_REQUIRED,
  PAYMENTS_COMPANY_TOO_LONG,
  PAYMENTS_COUNTRY_REQUIRED,
  PAYMENTS_CREDIT_CARD_BASE_EXPIRED,
  PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED,
  PAYMENTS_CREDIT_CARD_BASE_INVALID_START_DATE_OR_ISSUE_NUMBER_FOR_DEBIT,
  PAYMENTS_CREDIT_CARD_BRAND_NOT_SUPPORTED,
  PAYMENTS_CREDIT_CARD_FIRST_NAME_BLANK,
  PAYMENTS_CREDIT_CARD_GENERIC,
  PAYMENTS_CREDIT_CARD_LAST_NAME_BLANK,
  PAYMENTS_CREDIT_CARD_MONTH_INCLUSION,
  PAYMENTS_CREDIT_CARD_NAME_INVALID,
  PAYMENTS_CREDIT_CARD_NUMBER_INVALID,
  PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT,
  PAYMENTS_CREDIT_CARD_SESSION_ID,
  PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK,
  PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE,
  PAYMENTS_CREDIT_CARD_YEAR_EXPIRED,
  PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR,
  PAYMENTS_FIRST_NAME_INVALID,
  PAYMENTS_FIRST_NAME_REQUIRED,
  PAYMENTS_FIRST_NAME_TOO_LONG,
  PAYMENTS_INVALID_POSTAL_CODE_FOR_COUNTRY,
  PAYMENTS_INVALID_POSTAL_CODE_FOR_ZONE,
  PAYMENTS_LAST_NAME_INVALID,
  PAYMENTS_LAST_NAME_REQUIRED,
  PAYMENTS_LAST_NAME_TOO_LONG,
  PAYMENTS_METHOD_UNAVAILABLE,
  PAYMENTS_METHOD_REQUIRED,
  PAYMENTS_UNACCEPTABLE_PAYMENT_AMOUNT,
  PAYMENTS_PHONE_NUMBER_INVALID,
  PAYMENTS_PHONE_NUMBER_REQUIRED,
  PAYMENTS_POSTAL_CODE_INVALID,
  PAYMENTS_POSTAL_CODE_REQUIRED,
  PAYMENTS_SHOPIFY_PAYMENTS_REQUIRED,
  PAYMENTS_WALLET_CONTENT_MISSING,
  PAYMENTS_BILLING_ADDRESS_ZONE_NOT_FOUND,
  PAYMENTS_BILLING_ADDRESS_ZONE_REQUIRED_FOR_COUNTRY,
  TAXES_MUST_BE_DEFINED,
  TAXES_LINE_ID_NOT_FOUND,
  TAXES_DELIVERY_GROUP_ID_NOT_FOUND,
  $unknown
}

String toJson$Enum$SubmissionErrorCode(Enum$SubmissionErrorCode e) {
  switch (e) {
    case Enum$SubmissionErrorCode.ERROR:
      return r'ERROR';
    case Enum$SubmissionErrorCode.NO_DELIVERY_GROUP_SELECTED:
      return r'NO_DELIVERY_GROUP_SELECTED';
    case Enum$SubmissionErrorCode.BUYER_IDENTITY_EMAIL_IS_INVALID:
      return r'BUYER_IDENTITY_EMAIL_IS_INVALID';
    case Enum$SubmissionErrorCode.BUYER_IDENTITY_EMAIL_REQUIRED:
      return r'BUYER_IDENTITY_EMAIL_REQUIRED';
    case Enum$SubmissionErrorCode.BUYER_IDENTITY_PHONE_IS_INVALID:
      return r'BUYER_IDENTITY_PHONE_IS_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS1_INVALID:
      return r'DELIVERY_ADDRESS1_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS1_REQUIRED:
      return r'DELIVERY_ADDRESS1_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS1_TOO_LONG:
      return r'DELIVERY_ADDRESS1_TOO_LONG';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS2_INVALID:
      return r'DELIVERY_ADDRESS2_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS2_REQUIRED:
      return r'DELIVERY_ADDRESS2_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS2_TOO_LONG:
      return r'DELIVERY_ADDRESS2_TOO_LONG';
    case Enum$SubmissionErrorCode.DELIVERY_CITY_INVALID:
      return r'DELIVERY_CITY_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_CITY_REQUIRED:
      return r'DELIVERY_CITY_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_CITY_TOO_LONG:
      return r'DELIVERY_CITY_TOO_LONG';
    case Enum$SubmissionErrorCode.DELIVERY_COMPANY_INVALID:
      return r'DELIVERY_COMPANY_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_COMPANY_REQUIRED:
      return r'DELIVERY_COMPANY_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_COMPANY_TOO_LONG:
      return r'DELIVERY_COMPANY_TOO_LONG';
    case Enum$SubmissionErrorCode.DELIVERY_COUNTRY_REQUIRED:
      return r'DELIVERY_COUNTRY_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_FIRST_NAME_INVALID:
      return r'DELIVERY_FIRST_NAME_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_FIRST_NAME_REQUIRED:
      return r'DELIVERY_FIRST_NAME_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_FIRST_NAME_TOO_LONG:
      return r'DELIVERY_FIRST_NAME_TOO_LONG';
    case Enum$SubmissionErrorCode.DELIVERY_INVALID_POSTAL_CODE_FOR_COUNTRY:
      return r'DELIVERY_INVALID_POSTAL_CODE_FOR_COUNTRY';
    case Enum$SubmissionErrorCode.DELIVERY_INVALID_POSTAL_CODE_FOR_ZONE:
      return r'DELIVERY_INVALID_POSTAL_CODE_FOR_ZONE';
    case Enum$SubmissionErrorCode.DELIVERY_LAST_NAME_INVALID:
      return r'DELIVERY_LAST_NAME_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_LAST_NAME_REQUIRED:
      return r'DELIVERY_LAST_NAME_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_LAST_NAME_TOO_LONG:
      return r'DELIVERY_LAST_NAME_TOO_LONG';
    case Enum$SubmissionErrorCode.DELIVERY_NO_DELIVERY_AVAILABLE:
      return r'DELIVERY_NO_DELIVERY_AVAILABLE';
    case Enum$SubmissionErrorCode
          .DELIVERY_NO_DELIVERY_AVAILABLE_FOR_MERCHANDISE_LINE:
      return r'DELIVERY_NO_DELIVERY_AVAILABLE_FOR_MERCHANDISE_LINE';
    case Enum$SubmissionErrorCode.DELIVERY_OPTIONS_PHONE_NUMBER_INVALID:
      return r'DELIVERY_OPTIONS_PHONE_NUMBER_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_OPTIONS_PHONE_NUMBER_REQUIRED:
      return r'DELIVERY_OPTIONS_PHONE_NUMBER_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_PHONE_NUMBER_INVALID:
      return r'DELIVERY_PHONE_NUMBER_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_PHONE_NUMBER_REQUIRED:
      return r'DELIVERY_PHONE_NUMBER_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_POSTAL_CODE_INVALID:
      return r'DELIVERY_POSTAL_CODE_INVALID';
    case Enum$SubmissionErrorCode.DELIVERY_POSTAL_CODE_REQUIRED:
      return r'DELIVERY_POSTAL_CODE_REQUIRED';
    case Enum$SubmissionErrorCode.DELIVERY_ZONE_NOT_FOUND:
      return r'DELIVERY_ZONE_NOT_FOUND';
    case Enum$SubmissionErrorCode.DELIVERY_ZONE_REQUIRED_FOR_COUNTRY:
      return r'DELIVERY_ZONE_REQUIRED_FOR_COUNTRY';
    case Enum$SubmissionErrorCode.DELIVERY_ADDRESS_REQUIRED:
      return r'DELIVERY_ADDRESS_REQUIRED';
    case Enum$SubmissionErrorCode.MERCHANDISE_NOT_APPLICABLE:
      return r'MERCHANDISE_NOT_APPLICABLE';
    case Enum$SubmissionErrorCode.MERCHANDISE_LINE_LIMIT_REACHED:
      return r'MERCHANDISE_LINE_LIMIT_REACHED';
    case Enum$SubmissionErrorCode.MERCHANDISE_NOT_ENOUGH_STOCK_AVAILABLE:
      return r'MERCHANDISE_NOT_ENOUGH_STOCK_AVAILABLE';
    case Enum$SubmissionErrorCode.MERCHANDISE_OUT_OF_STOCK:
      return r'MERCHANDISE_OUT_OF_STOCK';
    case Enum$SubmissionErrorCode.MERCHANDISE_PRODUCT_NOT_PUBLISHED:
      return r'MERCHANDISE_PRODUCT_NOT_PUBLISHED';
    case Enum$SubmissionErrorCode.PAYMENTS_ADDRESS1_INVALID:
      return r'PAYMENTS_ADDRESS1_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_ADDRESS1_REQUIRED:
      return r'PAYMENTS_ADDRESS1_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_ADDRESS1_TOO_LONG:
      return r'PAYMENTS_ADDRESS1_TOO_LONG';
    case Enum$SubmissionErrorCode.PAYMENTS_ADDRESS2_INVALID:
      return r'PAYMENTS_ADDRESS2_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_ADDRESS2_REQUIRED:
      return r'PAYMENTS_ADDRESS2_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_ADDRESS2_TOO_LONG:
      return r'PAYMENTS_ADDRESS2_TOO_LONG';
    case Enum$SubmissionErrorCode.PAYMENTS_CITY_INVALID:
      return r'PAYMENTS_CITY_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_CITY_REQUIRED:
      return r'PAYMENTS_CITY_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_CITY_TOO_LONG:
      return r'PAYMENTS_CITY_TOO_LONG';
    case Enum$SubmissionErrorCode.PAYMENTS_COMPANY_INVALID:
      return r'PAYMENTS_COMPANY_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_COMPANY_REQUIRED:
      return r'PAYMENTS_COMPANY_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_COMPANY_TOO_LONG:
      return r'PAYMENTS_COMPANY_TOO_LONG';
    case Enum$SubmissionErrorCode.PAYMENTS_COUNTRY_REQUIRED:
      return r'PAYMENTS_COUNTRY_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_BASE_EXPIRED:
      return r'PAYMENTS_CREDIT_CARD_BASE_EXPIRED';
    case Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED:
      return r'PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED';
    case Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_BASE_INVALID_START_DATE_OR_ISSUE_NUMBER_FOR_DEBIT:
      return r'PAYMENTS_CREDIT_CARD_BASE_INVALID_START_DATE_OR_ISSUE_NUMBER_FOR_DEBIT';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_BRAND_NOT_SUPPORTED:
      return r'PAYMENTS_CREDIT_CARD_BRAND_NOT_SUPPORTED';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_FIRST_NAME_BLANK:
      return r'PAYMENTS_CREDIT_CARD_FIRST_NAME_BLANK';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_GENERIC:
      return r'PAYMENTS_CREDIT_CARD_GENERIC';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_LAST_NAME_BLANK:
      return r'PAYMENTS_CREDIT_CARD_LAST_NAME_BLANK';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_MONTH_INCLUSION:
      return r'PAYMENTS_CREDIT_CARD_MONTH_INCLUSION';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_NAME_INVALID:
      return r'PAYMENTS_CREDIT_CARD_NAME_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_NUMBER_INVALID:
      return r'PAYMENTS_CREDIT_CARD_NUMBER_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT:
      return r'PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_SESSION_ID:
      return r'PAYMENTS_CREDIT_CARD_SESSION_ID';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK:
      return r'PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK';
    case Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE:
      return r'PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_YEAR_EXPIRED:
      return r'PAYMENTS_CREDIT_CARD_YEAR_EXPIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR:
      return r'PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR';
    case Enum$SubmissionErrorCode.PAYMENTS_FIRST_NAME_INVALID:
      return r'PAYMENTS_FIRST_NAME_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_FIRST_NAME_REQUIRED:
      return r'PAYMENTS_FIRST_NAME_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_FIRST_NAME_TOO_LONG:
      return r'PAYMENTS_FIRST_NAME_TOO_LONG';
    case Enum$SubmissionErrorCode.PAYMENTS_INVALID_POSTAL_CODE_FOR_COUNTRY:
      return r'PAYMENTS_INVALID_POSTAL_CODE_FOR_COUNTRY';
    case Enum$SubmissionErrorCode.PAYMENTS_INVALID_POSTAL_CODE_FOR_ZONE:
      return r'PAYMENTS_INVALID_POSTAL_CODE_FOR_ZONE';
    case Enum$SubmissionErrorCode.PAYMENTS_LAST_NAME_INVALID:
      return r'PAYMENTS_LAST_NAME_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_LAST_NAME_REQUIRED:
      return r'PAYMENTS_LAST_NAME_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_LAST_NAME_TOO_LONG:
      return r'PAYMENTS_LAST_NAME_TOO_LONG';
    case Enum$SubmissionErrorCode.PAYMENTS_METHOD_UNAVAILABLE:
      return r'PAYMENTS_METHOD_UNAVAILABLE';
    case Enum$SubmissionErrorCode.PAYMENTS_METHOD_REQUIRED:
      return r'PAYMENTS_METHOD_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_UNACCEPTABLE_PAYMENT_AMOUNT:
      return r'PAYMENTS_UNACCEPTABLE_PAYMENT_AMOUNT';
    case Enum$SubmissionErrorCode.PAYMENTS_PHONE_NUMBER_INVALID:
      return r'PAYMENTS_PHONE_NUMBER_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_PHONE_NUMBER_REQUIRED:
      return r'PAYMENTS_PHONE_NUMBER_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_POSTAL_CODE_INVALID:
      return r'PAYMENTS_POSTAL_CODE_INVALID';
    case Enum$SubmissionErrorCode.PAYMENTS_POSTAL_CODE_REQUIRED:
      return r'PAYMENTS_POSTAL_CODE_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_SHOPIFY_PAYMENTS_REQUIRED:
      return r'PAYMENTS_SHOPIFY_PAYMENTS_REQUIRED';
    case Enum$SubmissionErrorCode.PAYMENTS_WALLET_CONTENT_MISSING:
      return r'PAYMENTS_WALLET_CONTENT_MISSING';
    case Enum$SubmissionErrorCode.PAYMENTS_BILLING_ADDRESS_ZONE_NOT_FOUND:
      return r'PAYMENTS_BILLING_ADDRESS_ZONE_NOT_FOUND';
    case Enum$SubmissionErrorCode
          .PAYMENTS_BILLING_ADDRESS_ZONE_REQUIRED_FOR_COUNTRY:
      return r'PAYMENTS_BILLING_ADDRESS_ZONE_REQUIRED_FOR_COUNTRY';
    case Enum$SubmissionErrorCode.TAXES_MUST_BE_DEFINED:
      return r'TAXES_MUST_BE_DEFINED';
    case Enum$SubmissionErrorCode.TAXES_LINE_ID_NOT_FOUND:
      return r'TAXES_LINE_ID_NOT_FOUND';
    case Enum$SubmissionErrorCode.TAXES_DELIVERY_GROUP_ID_NOT_FOUND:
      return r'TAXES_DELIVERY_GROUP_ID_NOT_FOUND';
    case Enum$SubmissionErrorCode.$unknown:
      return r'$unknown';
  }
}

Enum$SubmissionErrorCode fromJson$Enum$SubmissionErrorCode(String value) {
  switch (value) {
    case r'ERROR':
      return Enum$SubmissionErrorCode.ERROR;
    case r'NO_DELIVERY_GROUP_SELECTED':
      return Enum$SubmissionErrorCode.NO_DELIVERY_GROUP_SELECTED;
    case r'BUYER_IDENTITY_EMAIL_IS_INVALID':
      return Enum$SubmissionErrorCode.BUYER_IDENTITY_EMAIL_IS_INVALID;
    case r'BUYER_IDENTITY_EMAIL_REQUIRED':
      return Enum$SubmissionErrorCode.BUYER_IDENTITY_EMAIL_REQUIRED;
    case r'BUYER_IDENTITY_PHONE_IS_INVALID':
      return Enum$SubmissionErrorCode.BUYER_IDENTITY_PHONE_IS_INVALID;
    case r'DELIVERY_ADDRESS1_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS1_INVALID;
    case r'DELIVERY_ADDRESS1_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS1_REQUIRED;
    case r'DELIVERY_ADDRESS1_TOO_LONG':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS1_TOO_LONG;
    case r'DELIVERY_ADDRESS2_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS2_INVALID;
    case r'DELIVERY_ADDRESS2_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS2_REQUIRED;
    case r'DELIVERY_ADDRESS2_TOO_LONG':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS2_TOO_LONG;
    case r'DELIVERY_CITY_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_CITY_INVALID;
    case r'DELIVERY_CITY_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_CITY_REQUIRED;
    case r'DELIVERY_CITY_TOO_LONG':
      return Enum$SubmissionErrorCode.DELIVERY_CITY_TOO_LONG;
    case r'DELIVERY_COMPANY_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_COMPANY_INVALID;
    case r'DELIVERY_COMPANY_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_COMPANY_REQUIRED;
    case r'DELIVERY_COMPANY_TOO_LONG':
      return Enum$SubmissionErrorCode.DELIVERY_COMPANY_TOO_LONG;
    case r'DELIVERY_COUNTRY_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_COUNTRY_REQUIRED;
    case r'DELIVERY_FIRST_NAME_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_FIRST_NAME_INVALID;
    case r'DELIVERY_FIRST_NAME_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_FIRST_NAME_REQUIRED;
    case r'DELIVERY_FIRST_NAME_TOO_LONG':
      return Enum$SubmissionErrorCode.DELIVERY_FIRST_NAME_TOO_LONG;
    case r'DELIVERY_INVALID_POSTAL_CODE_FOR_COUNTRY':
      return Enum$SubmissionErrorCode.DELIVERY_INVALID_POSTAL_CODE_FOR_COUNTRY;
    case r'DELIVERY_INVALID_POSTAL_CODE_FOR_ZONE':
      return Enum$SubmissionErrorCode.DELIVERY_INVALID_POSTAL_CODE_FOR_ZONE;
    case r'DELIVERY_LAST_NAME_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_LAST_NAME_INVALID;
    case r'DELIVERY_LAST_NAME_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_LAST_NAME_REQUIRED;
    case r'DELIVERY_LAST_NAME_TOO_LONG':
      return Enum$SubmissionErrorCode.DELIVERY_LAST_NAME_TOO_LONG;
    case r'DELIVERY_NO_DELIVERY_AVAILABLE':
      return Enum$SubmissionErrorCode.DELIVERY_NO_DELIVERY_AVAILABLE;
    case r'DELIVERY_NO_DELIVERY_AVAILABLE_FOR_MERCHANDISE_LINE':
      return Enum$SubmissionErrorCode
          .DELIVERY_NO_DELIVERY_AVAILABLE_FOR_MERCHANDISE_LINE;
    case r'DELIVERY_OPTIONS_PHONE_NUMBER_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_OPTIONS_PHONE_NUMBER_INVALID;
    case r'DELIVERY_OPTIONS_PHONE_NUMBER_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_OPTIONS_PHONE_NUMBER_REQUIRED;
    case r'DELIVERY_PHONE_NUMBER_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_PHONE_NUMBER_INVALID;
    case r'DELIVERY_PHONE_NUMBER_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_PHONE_NUMBER_REQUIRED;
    case r'DELIVERY_POSTAL_CODE_INVALID':
      return Enum$SubmissionErrorCode.DELIVERY_POSTAL_CODE_INVALID;
    case r'DELIVERY_POSTAL_CODE_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_POSTAL_CODE_REQUIRED;
    case r'DELIVERY_ZONE_NOT_FOUND':
      return Enum$SubmissionErrorCode.DELIVERY_ZONE_NOT_FOUND;
    case r'DELIVERY_ZONE_REQUIRED_FOR_COUNTRY':
      return Enum$SubmissionErrorCode.DELIVERY_ZONE_REQUIRED_FOR_COUNTRY;
    case r'DELIVERY_ADDRESS_REQUIRED':
      return Enum$SubmissionErrorCode.DELIVERY_ADDRESS_REQUIRED;
    case r'MERCHANDISE_NOT_APPLICABLE':
      return Enum$SubmissionErrorCode.MERCHANDISE_NOT_APPLICABLE;
    case r'MERCHANDISE_LINE_LIMIT_REACHED':
      return Enum$SubmissionErrorCode.MERCHANDISE_LINE_LIMIT_REACHED;
    case r'MERCHANDISE_NOT_ENOUGH_STOCK_AVAILABLE':
      return Enum$SubmissionErrorCode.MERCHANDISE_NOT_ENOUGH_STOCK_AVAILABLE;
    case r'MERCHANDISE_OUT_OF_STOCK':
      return Enum$SubmissionErrorCode.MERCHANDISE_OUT_OF_STOCK;
    case r'MERCHANDISE_PRODUCT_NOT_PUBLISHED':
      return Enum$SubmissionErrorCode.MERCHANDISE_PRODUCT_NOT_PUBLISHED;
    case r'PAYMENTS_ADDRESS1_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_ADDRESS1_INVALID;
    case r'PAYMENTS_ADDRESS1_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_ADDRESS1_REQUIRED;
    case r'PAYMENTS_ADDRESS1_TOO_LONG':
      return Enum$SubmissionErrorCode.PAYMENTS_ADDRESS1_TOO_LONG;
    case r'PAYMENTS_ADDRESS2_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_ADDRESS2_INVALID;
    case r'PAYMENTS_ADDRESS2_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_ADDRESS2_REQUIRED;
    case r'PAYMENTS_ADDRESS2_TOO_LONG':
      return Enum$SubmissionErrorCode.PAYMENTS_ADDRESS2_TOO_LONG;
    case r'PAYMENTS_CITY_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_CITY_INVALID;
    case r'PAYMENTS_CITY_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_CITY_REQUIRED;
    case r'PAYMENTS_CITY_TOO_LONG':
      return Enum$SubmissionErrorCode.PAYMENTS_CITY_TOO_LONG;
    case r'PAYMENTS_COMPANY_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_COMPANY_INVALID;
    case r'PAYMENTS_COMPANY_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_COMPANY_REQUIRED;
    case r'PAYMENTS_COMPANY_TOO_LONG':
      return Enum$SubmissionErrorCode.PAYMENTS_COMPANY_TOO_LONG;
    case r'PAYMENTS_COUNTRY_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_COUNTRY_REQUIRED;
    case r'PAYMENTS_CREDIT_CARD_BASE_EXPIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_BASE_EXPIRED;
    case r'PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED':
      return Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_BASE_GATEWAY_NOT_SUPPORTED;
    case r'PAYMENTS_CREDIT_CARD_BASE_INVALID_START_DATE_OR_ISSUE_NUMBER_FOR_DEBIT':
      return Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_BASE_INVALID_START_DATE_OR_ISSUE_NUMBER_FOR_DEBIT;
    case r'PAYMENTS_CREDIT_CARD_BRAND_NOT_SUPPORTED':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_BRAND_NOT_SUPPORTED;
    case r'PAYMENTS_CREDIT_CARD_FIRST_NAME_BLANK':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_FIRST_NAME_BLANK;
    case r'PAYMENTS_CREDIT_CARD_GENERIC':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_GENERIC;
    case r'PAYMENTS_CREDIT_CARD_LAST_NAME_BLANK':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_LAST_NAME_BLANK;
    case r'PAYMENTS_CREDIT_CARD_MONTH_INCLUSION':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_MONTH_INCLUSION;
    case r'PAYMENTS_CREDIT_CARD_NAME_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_NAME_INVALID;
    case r'PAYMENTS_CREDIT_CARD_NUMBER_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_NUMBER_INVALID;
    case r'PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT':
      return Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_NUMBER_INVALID_FORMAT;
    case r'PAYMENTS_CREDIT_CARD_SESSION_ID':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_SESSION_ID;
    case r'PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK':
      return Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_BLANK;
    case r'PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE':
      return Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_VERIFICATION_VALUE_INVALID_FOR_CARD_TYPE;
    case r'PAYMENTS_CREDIT_CARD_YEAR_EXPIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_CREDIT_CARD_YEAR_EXPIRED;
    case r'PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR':
      return Enum$SubmissionErrorCode
          .PAYMENTS_CREDIT_CARD_YEAR_INVALID_EXPIRY_YEAR;
    case r'PAYMENTS_FIRST_NAME_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_FIRST_NAME_INVALID;
    case r'PAYMENTS_FIRST_NAME_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_FIRST_NAME_REQUIRED;
    case r'PAYMENTS_FIRST_NAME_TOO_LONG':
      return Enum$SubmissionErrorCode.PAYMENTS_FIRST_NAME_TOO_LONG;
    case r'PAYMENTS_INVALID_POSTAL_CODE_FOR_COUNTRY':
      return Enum$SubmissionErrorCode.PAYMENTS_INVALID_POSTAL_CODE_FOR_COUNTRY;
    case r'PAYMENTS_INVALID_POSTAL_CODE_FOR_ZONE':
      return Enum$SubmissionErrorCode.PAYMENTS_INVALID_POSTAL_CODE_FOR_ZONE;
    case r'PAYMENTS_LAST_NAME_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_LAST_NAME_INVALID;
    case r'PAYMENTS_LAST_NAME_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_LAST_NAME_REQUIRED;
    case r'PAYMENTS_LAST_NAME_TOO_LONG':
      return Enum$SubmissionErrorCode.PAYMENTS_LAST_NAME_TOO_LONG;
    case r'PAYMENTS_METHOD_UNAVAILABLE':
      return Enum$SubmissionErrorCode.PAYMENTS_METHOD_UNAVAILABLE;
    case r'PAYMENTS_METHOD_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_METHOD_REQUIRED;
    case r'PAYMENTS_UNACCEPTABLE_PAYMENT_AMOUNT':
      return Enum$SubmissionErrorCode.PAYMENTS_UNACCEPTABLE_PAYMENT_AMOUNT;
    case r'PAYMENTS_PHONE_NUMBER_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_PHONE_NUMBER_INVALID;
    case r'PAYMENTS_PHONE_NUMBER_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_PHONE_NUMBER_REQUIRED;
    case r'PAYMENTS_POSTAL_CODE_INVALID':
      return Enum$SubmissionErrorCode.PAYMENTS_POSTAL_CODE_INVALID;
    case r'PAYMENTS_POSTAL_CODE_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_POSTAL_CODE_REQUIRED;
    case r'PAYMENTS_SHOPIFY_PAYMENTS_REQUIRED':
      return Enum$SubmissionErrorCode.PAYMENTS_SHOPIFY_PAYMENTS_REQUIRED;
    case r'PAYMENTS_WALLET_CONTENT_MISSING':
      return Enum$SubmissionErrorCode.PAYMENTS_WALLET_CONTENT_MISSING;
    case r'PAYMENTS_BILLING_ADDRESS_ZONE_NOT_FOUND':
      return Enum$SubmissionErrorCode.PAYMENTS_BILLING_ADDRESS_ZONE_NOT_FOUND;
    case r'PAYMENTS_BILLING_ADDRESS_ZONE_REQUIRED_FOR_COUNTRY':
      return Enum$SubmissionErrorCode
          .PAYMENTS_BILLING_ADDRESS_ZONE_REQUIRED_FOR_COUNTRY;
    case r'TAXES_MUST_BE_DEFINED':
      return Enum$SubmissionErrorCode.TAXES_MUST_BE_DEFINED;
    case r'TAXES_LINE_ID_NOT_FOUND':
      return Enum$SubmissionErrorCode.TAXES_LINE_ID_NOT_FOUND;
    case r'TAXES_DELIVERY_GROUP_ID_NOT_FOUND':
      return Enum$SubmissionErrorCode.TAXES_DELIVERY_GROUP_ID_NOT_FOUND;
    default:
      return Enum$SubmissionErrorCode.$unknown;
  }
}

enum Enum$TransactionKind {
  SALE,
  CAPTURE,
  AUTHORIZATION,
  EMV_AUTHORIZATION,
  CHANGE,
  $unknown
}

String toJson$Enum$TransactionKind(Enum$TransactionKind e) {
  switch (e) {
    case Enum$TransactionKind.SALE:
      return r'SALE';
    case Enum$TransactionKind.CAPTURE:
      return r'CAPTURE';
    case Enum$TransactionKind.AUTHORIZATION:
      return r'AUTHORIZATION';
    case Enum$TransactionKind.EMV_AUTHORIZATION:
      return r'EMV_AUTHORIZATION';
    case Enum$TransactionKind.CHANGE:
      return r'CHANGE';
    case Enum$TransactionKind.$unknown:
      return r'$unknown';
  }
}

Enum$TransactionKind fromJson$Enum$TransactionKind(String value) {
  switch (value) {
    case r'SALE':
      return Enum$TransactionKind.SALE;
    case r'CAPTURE':
      return Enum$TransactionKind.CAPTURE;
    case r'AUTHORIZATION':
      return Enum$TransactionKind.AUTHORIZATION;
    case r'EMV_AUTHORIZATION':
      return Enum$TransactionKind.EMV_AUTHORIZATION;
    case r'CHANGE':
      return Enum$TransactionKind.CHANGE;
    default:
      return Enum$TransactionKind.$unknown;
  }
}

enum Enum$TransactionStatus { PENDING, SUCCESS, FAILURE, ERROR, $unknown }

String toJson$Enum$TransactionStatus(Enum$TransactionStatus e) {
  switch (e) {
    case Enum$TransactionStatus.PENDING:
      return r'PENDING';
    case Enum$TransactionStatus.SUCCESS:
      return r'SUCCESS';
    case Enum$TransactionStatus.FAILURE:
      return r'FAILURE';
    case Enum$TransactionStatus.ERROR:
      return r'ERROR';
    case Enum$TransactionStatus.$unknown:
      return r'$unknown';
  }
}

Enum$TransactionStatus fromJson$Enum$TransactionStatus(String value) {
  switch (value) {
    case r'PENDING':
      return Enum$TransactionStatus.PENDING;
    case r'SUCCESS':
      return Enum$TransactionStatus.SUCCESS;
    case r'FAILURE':
      return Enum$TransactionStatus.FAILURE;
    case r'ERROR':
      return Enum$TransactionStatus.ERROR;
    default:
      return Enum$TransactionStatus.$unknown;
  }
}

enum Enum$UnitPriceMeasurementMeasuredType {
  VOLUME,
  WEIGHT,
  LENGTH,
  AREA,
  $unknown
}

String toJson$Enum$UnitPriceMeasurementMeasuredType(
    Enum$UnitPriceMeasurementMeasuredType e) {
  switch (e) {
    case Enum$UnitPriceMeasurementMeasuredType.VOLUME:
      return r'VOLUME';
    case Enum$UnitPriceMeasurementMeasuredType.WEIGHT:
      return r'WEIGHT';
    case Enum$UnitPriceMeasurementMeasuredType.LENGTH:
      return r'LENGTH';
    case Enum$UnitPriceMeasurementMeasuredType.AREA:
      return r'AREA';
    case Enum$UnitPriceMeasurementMeasuredType.$unknown:
      return r'$unknown';
  }
}

Enum$UnitPriceMeasurementMeasuredType
    fromJson$Enum$UnitPriceMeasurementMeasuredType(String value) {
  switch (value) {
    case r'VOLUME':
      return Enum$UnitPriceMeasurementMeasuredType.VOLUME;
    case r'WEIGHT':
      return Enum$UnitPriceMeasurementMeasuredType.WEIGHT;
    case r'LENGTH':
      return Enum$UnitPriceMeasurementMeasuredType.LENGTH;
    case r'AREA':
      return Enum$UnitPriceMeasurementMeasuredType.AREA;
    default:
      return Enum$UnitPriceMeasurementMeasuredType.$unknown;
  }
}

enum Enum$UnitPriceMeasurementMeasuredUnit {
  ML,
  CL,
  L,
  M3,
  MG,
  G,
  KG,
  MM,
  CM,
  M,
  M2,
  $unknown
}

String toJson$Enum$UnitPriceMeasurementMeasuredUnit(
    Enum$UnitPriceMeasurementMeasuredUnit e) {
  switch (e) {
    case Enum$UnitPriceMeasurementMeasuredUnit.ML:
      return r'ML';
    case Enum$UnitPriceMeasurementMeasuredUnit.CL:
      return r'CL';
    case Enum$UnitPriceMeasurementMeasuredUnit.L:
      return r'L';
    case Enum$UnitPriceMeasurementMeasuredUnit.M3:
      return r'M3';
    case Enum$UnitPriceMeasurementMeasuredUnit.MG:
      return r'MG';
    case Enum$UnitPriceMeasurementMeasuredUnit.G:
      return r'G';
    case Enum$UnitPriceMeasurementMeasuredUnit.KG:
      return r'KG';
    case Enum$UnitPriceMeasurementMeasuredUnit.MM:
      return r'MM';
    case Enum$UnitPriceMeasurementMeasuredUnit.CM:
      return r'CM';
    case Enum$UnitPriceMeasurementMeasuredUnit.M:
      return r'M';
    case Enum$UnitPriceMeasurementMeasuredUnit.M2:
      return r'M2';
    case Enum$UnitPriceMeasurementMeasuredUnit.$unknown:
      return r'$unknown';
  }
}

Enum$UnitPriceMeasurementMeasuredUnit
    fromJson$Enum$UnitPriceMeasurementMeasuredUnit(String value) {
  switch (value) {
    case r'ML':
      return Enum$UnitPriceMeasurementMeasuredUnit.ML;
    case r'CL':
      return Enum$UnitPriceMeasurementMeasuredUnit.CL;
    case r'L':
      return Enum$UnitPriceMeasurementMeasuredUnit.L;
    case r'M3':
      return Enum$UnitPriceMeasurementMeasuredUnit.M3;
    case r'MG':
      return Enum$UnitPriceMeasurementMeasuredUnit.MG;
    case r'G':
      return Enum$UnitPriceMeasurementMeasuredUnit.G;
    case r'KG':
      return Enum$UnitPriceMeasurementMeasuredUnit.KG;
    case r'MM':
      return Enum$UnitPriceMeasurementMeasuredUnit.MM;
    case r'CM':
      return Enum$UnitPriceMeasurementMeasuredUnit.CM;
    case r'M':
      return Enum$UnitPriceMeasurementMeasuredUnit.M;
    case r'M2':
      return Enum$UnitPriceMeasurementMeasuredUnit.M2;
    default:
      return Enum$UnitPriceMeasurementMeasuredUnit.$unknown;
  }
}

enum Enum$UnitSystem { IMPERIAL_SYSTEM, METRIC_SYSTEM, $unknown }

String toJson$Enum$UnitSystem(Enum$UnitSystem e) {
  switch (e) {
    case Enum$UnitSystem.IMPERIAL_SYSTEM:
      return r'IMPERIAL_SYSTEM';
    case Enum$UnitSystem.METRIC_SYSTEM:
      return r'METRIC_SYSTEM';
    case Enum$UnitSystem.$unknown:
      return r'$unknown';
  }
}

Enum$UnitSystem fromJson$Enum$UnitSystem(String value) {
  switch (value) {
    case r'IMPERIAL_SYSTEM':
      return Enum$UnitSystem.IMPERIAL_SYSTEM;
    case r'METRIC_SYSTEM':
      return Enum$UnitSystem.METRIC_SYSTEM;
    default:
      return Enum$UnitSystem.$unknown;
  }
}

enum Enum$WeightUnit { KILOGRAMS, GRAMS, POUNDS, OUNCES, $unknown }

String toJson$Enum$WeightUnit(Enum$WeightUnit e) {
  switch (e) {
    case Enum$WeightUnit.KILOGRAMS:
      return r'KILOGRAMS';
    case Enum$WeightUnit.GRAMS:
      return r'GRAMS';
    case Enum$WeightUnit.POUNDS:
      return r'POUNDS';
    case Enum$WeightUnit.OUNCES:
      return r'OUNCES';
    case Enum$WeightUnit.$unknown:
      return r'$unknown';
  }
}

Enum$WeightUnit fromJson$Enum$WeightUnit(String value) {
  switch (value) {
    case r'KILOGRAMS':
      return Enum$WeightUnit.KILOGRAMS;
    case r'GRAMS':
      return Enum$WeightUnit.GRAMS;
    case r'POUNDS':
      return Enum$WeightUnit.POUNDS;
    case r'OUNCES':
      return Enum$WeightUnit.OUNCES;
    default:
      return Enum$WeightUnit.$unknown;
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

const possibleTypesMap = <String, Set<String>>{
  'Node': {
    'AppliedGiftCard',
    'Article',
    'Blog',
    'Cart',
    'CartLine',
    'Checkout',
    'CheckoutLineItem',
    'Collection',
    'Comment',
    'ComponentizableCartLine',
    'ExternalVideo',
    'GenericFile',
    'Location',
    'MailingAddress',
    'Market',
    'MediaImage',
    'MediaPresentation',
    'Menu',
    'MenuItem',
    'Metafield',
    'Metaobject',
    'Model3d',
    'Order',
    'Page',
    'Payment',
    'Product',
    'ProductOption',
    'ProductVariant',
    'Shop',
    'ShopPolicy',
    'UrlRedirect',
    'Video',
  },
  'HasMetafields': {
    'Article',
    'Blog',
    'Cart',
    'Collection',
    'Customer',
    'Location',
    'Market',
    'Order',
    'Page',
    'Product',
    'ProductVariant',
    'Shop',
  },
  'OnlineStorePublishable': {
    'Article',
    'Blog',
    'Collection',
    'Metaobject',
    'Page',
    'Product',
  },
  'Trackable': {
    'Article',
    'Collection',
    'Page',
    'Product',
    'SearchQuerySuggestion',
  },
  'DiscountApplication': {
    'AutomaticDiscountApplication',
    'DiscountCodeApplication',
    'ManualDiscountApplication',
    'ScriptDiscountApplication',
  },
  'CartDiscountAllocation': {
    'CartAutomaticDiscountAllocation',
    'CartCodeDiscountAllocation',
    'CartCustomDiscountAllocation',
  },
  'CartCompletionAction': {'CompletePaymentChallenge'},
  'CartCompletionAttemptResult': {
    'CartCompletionActionRequired',
    'CartCompletionFailed',
    'CartCompletionProcessing',
    'CartCompletionSuccess',
  },
  'BaseCartLine': {
    'CartLine',
    'ComponentizableCartLine',
  },
  'CartSubmitForCompletionResult': {
    'SubmitAlreadyAccepted',
    'SubmitFailed',
    'SubmitSuccess',
    'SubmitThrottled',
  },
  'DisplayableError': {
    'CartUserError',
    'CheckoutUserError',
    'CustomerUserError',
    'MetafieldDeleteUserError',
    'MetafieldsSetUserError',
    'UserError',
  },
  'DeliveryAddress': {'MailingAddress'},
  'Media': {
    'ExternalVideo',
    'MediaImage',
    'Model3d',
    'Video',
  },
  'MenuItemResource': {
    'Article',
    'Blog',
    'Collection',
    'Page',
    'Product',
    'ShopPolicy',
  },
  'Merchandise': {'ProductVariant'},
  'MetafieldParentResource': {
    'Article',
    'Blog',
    'Cart',
    'Collection',
    'Customer',
    'Location',
    'Market',
    'Order',
    'Page',
    'Product',
    'ProductVariant',
    'Shop',
  },
  'MetafieldReference': {
    'Collection',
    'GenericFile',
    'MediaImage',
    'Metaobject',
    'Page',
    'Product',
    'ProductVariant',
    'Video',
  },
  'PricingValue': {
    'MoneyV2',
    'PricingPercentageValue',
  },
  'SearchResultItem': {
    'Article',
    'Page',
    'Product',
  },
  'SellingPlanCheckoutChargeValue': {
    'MoneyV2',
    'SellingPlanCheckoutChargePercentageValue',
  },
  'SellingPlanPriceAdjustmentValue': {
    'SellingPlanFixedAmountPriceAdjustment',
    'SellingPlanFixedPriceAdjustment',
    'SellingPlanPercentagePriceAdjustment',
  },
};
