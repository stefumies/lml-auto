# Lumoral app

Lumoral customer-facing mobile application powered by Flutter

## Setup

Follow instructions starting at [Flutter Install Guide](https://flutter.dev/docs/get-started/install) to set up development environment for your machine and the target platform. It's recommended to use the [VSCode](https://code.visualstudio.com/) as your main IDE.

### Run locally

1. Install [Firebase CLI](https://firebase.google.com/docs/cli#setup_update_cli). And then run

   ```sh
   firebase login
   ```

2. Install [flutterfire_cli](https://firebase.google.com/docs/flutter/setup?platform=ios#install-cli-tools) by running

   ```sh
   dart pub global activate flutterfire_cli
   ```

3. Get the configuration file for the Firebase project by running

   ```sh
   flutterfire configure --project=koite-app-dev --ios-bundle-id=com.koiteHealth.lumoralMobileApp --android-package-name=com.koiteHealth.lumoral_mobile_app --platforms="android,ios"
   ```

4. Download the [dev `.env` file from the 1Password vault](https://start.1password.com/open/i?a=MRYVJIFCVRGJFBPD4UBRSVRCXI&v=u2t4dyewypvtqhucmzglntbodq&i=ty7ty3lihcirashopib5bxqhf4&h=codemate.1password.com) and put in into the `/lumoral_mobile_app` folder. Or you can copy and rename the [`./.env.example`](.env.example) file and add your custom values there.
5. Run [the code generation command](#run-code-generator) to generate the dart code from the `.env` file.
6. Launch `Client Debug Run [DEV]` option from `.vscode/launch.json` by just pressing `F5` on keyboard in VSCode. Or you can just run `flutter run --flavor development` in your terminal.

#### To run on Android

Download the [`keystore.properties` file from the 1Password vault](https://start.1password.com/open/i?a=MRYVJIFCVRGJFBPD4UBRSVRCXI&v=u2t4dyewypvtqhucmzglntbodq&i=dsprq56dhtmfarago4iai3qfii&h=codemate.1password.com) and put in into the `/lumoral_mobile_app/android` folder.

#### To run on a physical iOS device

1. You need a MacOS.
2. You need to have the [bundler](https://bundler.io/guides/getting_started.html). Any modern distribution of Ruby comes with Bundler preinstalled by default. And the Rudy is preinstalled in MacOS.
3. Run with replacements

```sh
export MATCH_PASSWORD="COPY_FROM_1PASSWORD!!!"
export FASTLANE_USER="YOUR_APPLE_ID@EMAIL_HERE.COM!!!"
cd ./ios
bundle install
bundle exec fastlane match development --readonly
cd ../
```

The `MATCH_PASSWORD` can be found [in 1Password](https://start.1password.com/open/i?a=MRYVJIFCVRGJFBPD4UBRSVRCXI&v=u2t4dyewypvtqhucmzglntbodq&i=yiavdqb4srcnq65mtakq4q5qje&h=codemate.1password.com).  
The certs and profiles repo is `https://github.com/koite-health/apple_certs_profiles`.  
If you don't have the access you can use the ssh deploy key from the 1Password Vault.

This should install all the needed certs and profiles to run the app on a physical device.

### Test app

To share a test release that uses development endpoints, we're using [Firebase App Distribution](https://console.firebase.google.com/u/1/project/koite-app-dev/appdistribution/app/)

#### Invite a new tester

1. Firebase -> Release & Monitor -> App Distribution -> Invite new people by the invite link or add their email to the testers group manually.
2. For Android testers there are **no additional steps required**.  
   For iOS users: You'll get an email with the Apple device UDID of the tester by email. It should be added to [Apple developer devices list](https://developer.apple.com/account/resources/devices/list).
3. Run the commands to regenerate apple profiles to make the user being able to install the app:

```sh
export MATCH_PASSWORD="COPY_FROM_1PASSWORD!!!"
export FASTLANE_USER="YOUR_APPLE_ID@EMAIL_HERE.COM!!!"
cd ./ios
bundle install
bundle exec fastlane match adhoc --force_for_new_devices
cd ../
```

If you don't have the git access you can use the ssh deploy key from the 1Password Vault.

### IDE Settings

#### VS Code

The project uses the 120 chars line length. This is set in the `.vscode/settings.json`.  
If you need your own project level settings for VS Code you can create a `.vscode/workspace.code-workspace` and populate it with:

```json
{
    "folders": [
        {
            "path": ".."
        }
    ],
    "settings": {
        %YOUR OWN CUSTOM SETTINGS GO HERE%
    }
}
```

#### Android Studio

If you use Android Studio you should open the Settings window of it, then go to `Editor -> Code Style -> Dart` (you have to have the flutter/dart plugin installed). And set the line length to `120`.

## Git Branching and Commit Process

Our Git branching strategy is designed to streamline development and ensure quality control through automated checks and deployments. Here's a brief overview of how it works:

### Branches

- **Main Branch**: `main` — The production-ready code. Every commit to this branch triggers a deployment pipeline to the App Store and Google Play.
- **Development Branch**: `dev` — Integrates stable features and bug fixes before they go into `main`. Every commit to this branch triggers a deployment pipeline to Firebase App Distribution for the `developers` and `testers` groups.
- **Feature/Bug Branches**: Can be anything except `main`, `dev`, and `hotfix` — Used for developing new features. Making a PR or committing code to this PR triggers a deployment pipeline to Firebase App Distribution for the `developers` group.

The system automatically bumps the version number on the `dev` branch after the production release in the `release/bump_version_number` branch. A pull request is generated to merge these changes back into `dev` when the release is published to the stores.

## How schedule reminders are implemented

Given the app's business logic, when the users open the app, we fetch the schedule and based on the treatment dates, we reschedule all the reminders. Everytime the user updates the schedule, we cancel pending notifications and reschedule accordingly. This is done because on Android the functionality to schedule periodic notifications and cancel some dates (because the user reschedules a single date) is non-existent.

## GraphQL

The schemas, queries and mutations are located in the [graphql](./lib/graphql/) folder.
Make sure to get the latest schema from [lumoral_api](/lumoral_api/src/graphql/generated/schema.graphql)
Use [the code generation command](#run-code-generator) to generate the types.

## Update Shopify Subscriptions

The store functionality uses collections of products to filter them in the mobile application, as well as subscription products. We use selling plans from Shopify for the subscriptions. The selling plans are already created in both .fi and .se stores, and changes should be executed using the admin client from the app.

- If you need to create new selling plans, you can use [this query](./lib/graphql/shopify/selling_plans/create_selling_plans.graphql).
- To add products or product variants [use this](./lib/graphql/shopify/selling_plans/add_products_to_plan.graphql)
- To query the selling plans, use [this query](./lib/graphql/shopify/selling_plans/selling_plans.graphql)
- Also, take a look at all the mutations and queries that you can do via <https://shopify.dev/graphiql/admin-graphiql>

## Updating the `.env` file

When editing this file you have to delete the `lib/env.g.dart` file (the generator might not override the file if it already exists) and then run the code generation command.

Then update the file in the 1Password vault.

Also you should put the newly generated `env.g.dart` in base64 format to the GitHub Actions secret called `DEV_ENV_G_DART_BASE64` or `PROD_ENV_G_DART_BASE64` depends on which .env you edited

## Run code generator

```sh
dart run build_runner build --delete-conflicting-outputs
```

## Cleanup iOS build cache

Sometimes (specially after upgrading flutter/firebase) iOS fails to build. This command clears completely build cache:

```sh
cd ios && \
pod deintegrate && \
rm -f Podfile.lock && \
pod install && \
cd ../
```

## Code signing for iOS

[READ THE DOCS HERE!](https://docs.fastlane.tools/actions/match/)

You should perform the setup actions from [**FOR IOS PHYSICAL DEVICE ONLY**](#to-run-on-a-physical-ios-device) section first except the last command (`fastlane match`).

### Generate/update certificates and profiles

Nuke all certs:

```sh
bundle exec fastlane match nuke development && bundle exec fastlane match nuke distribution
```

For development:

```sh
bundle exec fastlane run match type:"development" force_for_new_devices:"true" verbose:"true" generate_apple_certs:"true"
```

For adhoc:

```sh
bundle exec fastlane run match type:"adhoc" force_for_new_devices:"true" verbose:"true"
```

For appstore:

```sh
bundle exec fastlane run match type:"appstore" force_for_new_devices:"true" verbose:"true"
```

Or in one line:

```sh
bundle exec fastlane match adhoc && bundle exec fastlane match development && bundle exec fastlane match appstore
```

## Useful Links

- [GitHub repo](https://github.com/koite-health/lumoral-app_2)
- [App Store App](https://apps.apple.com/us/app/lumoral/id6475810832)
- [Google Play App](https://play.google.com/store/apps/details?id=com.koiteHealth.lumoral_mobile_app)
