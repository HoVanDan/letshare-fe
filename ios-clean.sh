#!/bin/bash

echo "Cleaning Flutter project..."
fvm flutter clean

echo "Running flutter pub get..."
fvm flutter pub get

echo "Removing iOS build artifacts..."
cd ios || exit
rm -rf Pods Podfile.lock .symlinks build

echo "Removing Xcode DerivedData..."
rm -rf ~/Library/Developer/Xcode/DerivedData*
rm -rf ~/Library/Developer/Xcode/DerivedDataX*

echo "Installing CocoaPods..."
pod install

cd ..

echo "Cleanup done! Now you can run 'flutter run' or build again."
