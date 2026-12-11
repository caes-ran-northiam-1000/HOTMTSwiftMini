#!/bin/bash
# Build script for Hold On to my Texts Swift

echo "Building Swift package..."
swift build

echo "Creating .app bundle..."
rm -rf "Hold On to my Texts Swift.app"
mkdir -p "Hold On to my Texts Swift.app/Contents/MacOS"

echo "Copying executable..."
cp .build/debug/HoldOnToMyTextsSwift "Hold On to my Texts Swift.app/Contents/MacOS/"

echo "Done! Run with: swift run"
echo "Or run the .app bundle: open 'Hold On to my Texts Swift.app'"
