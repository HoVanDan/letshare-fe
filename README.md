# Let Share APP

Let Share mobile app

## Install project

To install all dependencies in the project, first run `flutter pub get`.
When using Apple M1 chip, consider installing pods with the following command `arch -x86_64 pod insall`.

Then, you'll need generated code. Run `flutter packages pub run build_runner build --delete-conflicting-outputs`.

Don't forget to target the right project -> Let Share, then go to `main.dart` file, and in the program bar, select 'Run' -> 'Start debugging'.

And in the end you need to create .env file for enviroment variables (base url, app run mode etc...) and copy and past all necessary content.
.env content you can find in documentation which is on the slite => Tech -> [DEV] Mobile -> .env

## Run app
To run app you need to precise the build flavor and set target main file:
`flutter run --target lib/app/main_prod.dart`
You can also run `main_dev.dart`, `main_stg.dart`.
Or you can run `./run.sh` file with flags '-dev, -stg, -prod'

### Edit demo data

If demo needs to have various type of posts, you can edit the list of data in the `fake_data.dart` file (lib/fake_data/fake_data.dart).
As class contains only static fields, you'll need to hot restart the emulator in order to have the new data.

### Generate code

To generate dart files (routing etc...) you need just run the `./gen.sh -code` file

### Generate APK file

Run `flutter build apk` in the project folder. The terminal will indicate the location of the built bundle.

### To create splash screen

1. Upload some splash screen image into assets/images/ and set the path to this image inside `pubscpec.yaml` file
```yaml
flutter_native_splash:
  image: assets/icons/logo.png
```

2. You can also set background color inside
```yaml
flutter_native_splash:
    ...
  color: "#ffffff"
```

3. And just run `./gen.sh -splash_screen` command on terminal or this commands to generate your splash screen
```bash
flutter clean
flutter pub get
flutter pub run flutter_native_splash:create
```

### Create app icon

1. Upload your app icon (it can be png, jpg, jpeg etc..) to assets/images/ and set the path to this image inside `pubscpec.yaml` file
```yaml
flutter_icons:
  image: assets/icons/logo.png
```
```bash
flutter pub run flutter_launcher_icons:main -f flutter_launcher_icons*
```

2. You can also set platform
```yaml
flutter_icons:
    ...
  android: true,
  ios: true,
  web: true,
  windows: true
  mac: true
```

3. And just run `./gen.sh -app_icon` command on terminal or this commands to generate your app icons
```bash
flutter clean
flutter pub get
flutter pub run flutter_launcher_icons_maker:main
```

### Rename app name (BundleId, appname etc...)
* Installation
```bash
flutter pub global activate rename
```

* Default Usage
```bash
flutter pub global run rename --bundleId com.onatcipli.networkUpp
flutter pub global run rename --appname "Network Upp"
```
By each
```bash
flutter pub global run rename --appname YourAppName --target ios
flutter pub global run rename --appname YourAppName --target android
flutter pub global run rename --appname YourAppName --target web
flutter pub global run rename --appname YourAppName --target macOS
flutter pub global run rename --appname YourAppName --target windows
```

### Codemagic
``` yaml
workflows:
  ios-workflow:
    name: iOS Workflow 
    # ....
    environment:
      ios_signing:
        distribution_type: app_store # or: ad_hoc | development | enterprise
        bundle_identifier: com.example.id
```

> **Note:** If you are publishing to the **App Store** or you are using **TestFlight**  to distribute your app to test users, set the `distribution_type` to `app_store`. 
When using a **third party app distribution service** such as Firebase App Distribution, set the `distribution_type` to `ad_hoc`

### Using provisioning profiles

To apply the profiles to your project during the build, add the following script before your build scripts:

``` yaml
  scripts:
    # ... your dependencies installation
    
    - name: Set up code signing settings on Xcode project
      script: xcode-project use-profiles
    
    # ... your build commands
```


## Configure scripts to build the app
Add the following scripts to your `codemagic.yaml` file in order to prepare the build environment and start the actual build process.
In this step, you can also define the build artifacts you are interested in. These files will be available for download when the build finishes. For more information about artifacts, see [here]([https://docs.codemagic.io/yaml-basic-configuration/yaml-getting-started/](https://docs.codemagic.io/yaml-basic-configuration/yaml-getting-started/)).

### Android
``` yaml
  scripts:
    - name: Set up local.properties
      script: | 
        echo "flutter.sdk=$HOME/programs/flutter" > "$CM_BUILD_DIR/android/local.properties"
    - name: Get Flutter packages
      script: | 
        flutter packages pub get
    - name: Build AAB with Flutter
      script: | 
        flutter build appbundle --release
    artifacts:
      - build/**/outputs/**/*.aab
      - build/**/outputs/**/mapping.txt
      - flutter_drive.log
```

> **Note**: To build an `.apk` version for debug, replace the build command with: `flutter build apk --debug`

### iOS
``` yaml
  scripts:
    - name: Set up code signing settings on Xcode project
      script: | 
        xcode-project use-profiles
    - name: Get Flutter packages
      script: | 
        flutter packages pub get
    - name: Install pods
      script: | 
        find . -name "Podfile" -execdir pod install \;
    - name: Flutter build ipa
      script: | 
        flutter build ipa --release \
          --build-name=1.0.0 \
          --export-options-plist=/Users/builder/export_options.plist
    artifacts:
      - build/ios/ipa/*.ipa
      - /tmp/xcodebuild_logs/*.log
      - flutter_drive.log
```

### FlutterFire Script
```bash
  ./flutterfire_config.sh prod
```

### Testing
All test you can find into `test/` folder. The file system is the same as `lib/` folder
To run test you need to:
1. Generate Mocks `./gen.sh -code`
2. Run Testing `flutter test`

### Platforms
* **Android**
* **IOS**
* MacOs
* Windows
* Web

### Data Sources
The code of mobile app you can find in Git: https://git.volcanly.me/tuan.nguyenvan/let_share
The Backend Api Documentation:https://git.volcanly.me/let_share/backend
The Design: https://www.figma.com/design/let_share

### App Architecture
For this project I chose the MVVM. More info about this design pattern you can find here:
1. https://flatteredwithflutter.com/using-mvvm-in-flutter-2022/
2. https://blog.devgenius.io/flutter-mvvm-architecture-with-provider-a81164ef6da6