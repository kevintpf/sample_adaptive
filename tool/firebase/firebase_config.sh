#The Firebase setup was made using the `flutterfire_cli`. For more details, check the README.md file.
#
# If you are reconfiguring the project, then you need to use `reconfigure` instead of `configure`.

flutterfire configure \
--project="-prod" \
--platforms="ios,android,web" \
--ios-build-config=Debug-production \
--ios-out=/ios/Runner/GoogleService-Info.plist \
--android-out=/android/app/google-services.json \
--ios-bundle-id="com.theprojectfactory.com" \
--android-package-name="com.theprojectfactory.com" \
--out=/lib/firebase/firebase_options_production.dart \
--overwrite-firebase-options \
--yes

flutterfire configure \
--project="-prod" \
--platforms="ios,android,web" \
--ios-build-config=Release-production \
--ios-out=/ios/Runner/GoogleService-Info.plist \
--android-out=/android/app/google-services.json \
--ios-bundle-id="com.theprojectfactory.com" \
--android-package-name="com.theprojectfactory.com" \
--out=/lib/firebase/firebase_options_production.dart \
--overwrite-firebase-options \
--yes

flutterfire configure \
--project="-stg" \
--platforms="ios,android,web" \
--ios-build-config=Debug-staging \
--ios-out=/ios/Runner/staging/GoogleService-Info.plist \
--android-out=/android/app/src/staging/google-services.json \
--ios-bundle-id="com.theprojectfactory.com.stg" \
--android-package-name="com.theprojectfactory.com.stg" \
--out=/lib/firebase/firebase_options_staging.dart

flutterfire configure \
--project="-stg" \
--platforms="ios,android,web" \
--ios-build-config=Release-staging \
--ios-out=/ios/Runner/staging/GoogleService-Info.plist \
--android-out=/android/app/src/staging/google-services.json \
--ios-bundle-id="com.theprojectfactory.com.stg" \
--android-package-name="com.theprojectfactory.com.stg" \
--out=/lib/firebase/firebase_options_staging.dart

flutterfire configure \
--project="-dev" \
--platforms="ios,android,web" \
--ios-build-config=Debug-development \
--ios-out=/ios/Runner/development/GoogleService-Info.plist \
--android-out=/android/app/src/development/google-services.json \
--ios-bundle-id="com.theprojectfactory.com.dev" \
--android-package-name="com.theprojectfactory.com.dev" \
--out=/lib/firebase/firebase_options_development.dart

flutterfire configure \
--project="-dev" \
--platforms="ios,android,web" \
--ios-build-config=Release-development \
--ios-out=/ios/Runner/development/GoogleService-Info.plist \
--android-out=/android/app/src/development/google-services.json \
--ios-bundle-id="com.theprojectfactory.com.dev" \
--android-package-name="com.theprojectfactory.com.dev" \
--out=/lib/firebase/firebase_options_development.dart
