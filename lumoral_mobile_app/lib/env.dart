import 'package:envied/envied.dart';

part 'env.g.dart';

@Envied(path: '.env', requireEnvFile: true, obfuscate: true)
abstract class Env {
  @EnviedField(varName: 'FI_SHOPIFY_STORE')
  static final String fiShopifyStore = _Env.fiShopifyStore;
  @EnviedField(varName: 'SE_SHOPIFY_STORE')
  static final String seShopifyStore = _Env.seShopifyStore;
  @EnviedField(varName: 'ADMIN_ACCESS_TOKEN')
  static final String adminAccessToken = _Env.adminAccessToken;
  @EnviedField(varName: 'ADMIN_URL')
  static final String adminUrl = _Env.adminUrl;
  @EnviedField(varName: 'FI_STOREFRONT_ACCESS_TOKEN')
  static final String fiStorefrontAccessToken = _Env.fiStorefrontAccessToken;
  @EnviedField(varName: 'SE_STOREFRONT_ACCESS_TOKEN')
  static final String seStorefrontAccessToken = _Env.seStorefrontAccessToken;
  @EnviedField(varName: 'LUMORAL_API_URL')
  static final String lumoralApiUrl = _Env.lumoralApiUrl;
}

// ! When editing this file you have to delete the `lib/env.g.dart` file (the generator might not override the file if it already exists) and then run the code generation command.
// ! Then update the file in the 1Password vault.
// ! Also you should put the newly generated `env.g.dart` in base64 format to the GitHub Actions secret called `DEV_ENV_G_DART_BASE64` or `PROD_ENV_G_DART_BASE64` depends on which .env you edited
