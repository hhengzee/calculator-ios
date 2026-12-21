# Build status

- result: failed
- time: 2026-12-21 05:35:57 UTC
- exit_code: 65

## Last 200 lines of build log

```
[32m==>[0m [1mDownloading bottle manifests[0m
✔︎ Bottle Manifest xcodegen (2.49.1)
[32m==>[0m [1mFetching downloads for: [32mxcodegen[39m[0m
✔︎ Bottle xcodegen (2.49.1)
[34m==>[0m [1mPouring xcodegen--2.49.1.arm64_sequoia.bottle.tar.gz[0m
🍺  /opt/homebrew/Cellar/xcodegen/2.49.1: 38 files, 9.8MB
icon written: /Users/runner/work/calculator-ios/calculator-ios/App/Assets.xcassets/AppIcon.appiconset/icon.png (19080 bytes)
⚙️  Generating plists...
⚙️  Generating project...
⚙️  Writing project...
Created project at /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
Command line invocation:
    /Applications/Xcode_16.4.app/Contents/Developer/usr/bin/xcodebuild -project Calculator.xcodeproj -scheme Calculator -configuration Release -sdk iphoneos -derivedDataPath build CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO build

Build settings from command line:
    CODE_SIGNING_ALLOWED = NO
    CODE_SIGNING_REQUIRED = NO
    SDKROOT = iphoneos18.5

--- xcodebuild: WARNING: Using the first of multiple matching destinations:
{ platform:iOS, id:dvtdevice-DVTiPhonePlaceholder-iphoneos:placeholder, name:Any iOS Device }
{ platform:macOS, arch:arm64, variant:Designed for [iPad,iPhone], id:1386ff6c2975491ae545729e10c1d8d0b4eae797, name:My Mac }
{ platform:iOS Simulator, id:dvtdevice-DVTiOSDeviceSimulatorPlaceholder-iphonesimulator:placeholder, name:Any iOS Simulator Device }
ComputePackagePrebuildTargetDependencyGraph

Prepare packages

CreateBuildRequest

SendProjectDescription

CreateBuildOperation

ComputeTargetDependencyGraph
note: Building targets in dependency order
note: Target dependency graph (1 target)
    Target 'Calculator' in project 'Calculator' (no dependencies)

GatherProvisioningInputs

CreateBuildDescription

ExecuteExternalTool /Applications/Xcode_16.4.app/Contents/Developer/usr/bin/actool --print-asset-tag-combinations --output-format xml1 /Users/runner/work/calculator-ios/calculator-ios/App/Assets.xcassets

ExecuteExternalTool /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang -v -E -dM -isysroot /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS18.5.sdk -x c -c /dev/null

ExecuteExternalTool /Applications/Xcode_16.4.app/Contents/Developer/usr/bin/actool --version --output-format xml1

ExecuteExternalTool /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/swiftc --version

ExecuteExternalTool /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld -version_details

Build description signature: 01bdfb0e68a06e2958a8fce7cd24e0b3
Build description path: /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/XCBuildData/01bdfb0e68a06e2958a8fce7cd24e0b3.xcbuilddata
CreateBuildDirectory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products
    cd /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
    builtin-create-build-directory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products

ClangStatCache /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang-stat-cache /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS18.5.sdk /Users/runner/work/calculator-ios/calculator-ios/build/SDKStatCaches.noindex/iphoneos18.5-22F76-a529daf784b3616c7c04a36aeb7f5c05.sdkstatcache
    cd /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
    /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang-stat-cache /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS18.5.sdk -o /Users/runner/work/calculator-ios/calculator-ios/build/SDKStatCaches.noindex/iphoneos18.5-22F76-a529daf784b3616c7c04a36aeb7f5c05.sdkstatcache

CreateBuildDirectory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex
    cd /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
    builtin-create-build-directory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator-94efe385e6811bf359d0a6ccd9cedc31-VFS-iphoneos/all-product-headers.yaml
    cd /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator-94efe385e6811bf359d0a6ccd9cedc31-VFS-iphoneos/all-product-headers.yaml

CreateBuildDirectory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/EagerLinkingTBDs/Release-iphoneos
    cd /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
    builtin-create-build-directory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/EagerLinkingTBDs/Release-iphoneos

CreateBuildDirectory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos
    cd /Users/runner/work/calculator-ios/calculator-ios/Calculator.xcodeproj
    builtin-create-build-directory /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator_const_extract_protocols.json (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator_const_extract_protocols.json

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.SwiftFileList (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.SwiftFileList

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.SwiftConstValuesFileList (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.SwiftConstValuesFileList

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.LinkFileList (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.LinkFileList

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator-OutputFileMap.json (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator-OutputFileMap.json

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator.hmap (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator.hmap

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator.DependencyStaticMetadataFileList (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator.DependencyStaticMetadataFileList

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator.DependencyMetadataFileList (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator.DependencyMetadataFileList

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-project-headers.hmap (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-project-headers.hmap

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-own-target-headers.hmap (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-own-target-headers.hmap

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-generated-files.hmap (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-generated-files.hmap

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-target-headers.hmap (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-target-headers.hmap

WriteAuxiliaryFile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-non-framework-target-headers.hmap (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    write-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-non-framework-target-headers.hmap

MkDir /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/Calculator.app (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    /bin/mkdir -p /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/Calculator.app

MkDir /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_output/unthinned (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    /bin/mkdir -p /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_output/unthinned

MkDir /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_output/thinned (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    /bin/mkdir -p /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_output/thinned

GenerateAssetSymbols /Users/runner/work/calculator-ios/calculator-ios/App/Assets.xcassets (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    /Applications/Xcode_16.4.app/Contents/Developer/usr/bin/actool /Users/runner/work/calculator-ios/calculator-ios/App/Assets.xcassets --compile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/Calculator.app --output-format human-readable-text --notices --warnings --export-dependency-info /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_dependencies --output-partial-info-plist /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_generated_info.plist --app-icon AppIcon --compress-pngs --enable-on-demand-resources YES --development-region en --target-device iphone --minimum-deployment-target 17.0 --platform iphoneos --bundle-identifier com.hh.calculator --generate-swift-asset-symbol-extensions NO --generate-swift-asset-symbols /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.swift --generate-objc-asset-symbols /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.h --generate-asset-symbol-index /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols-Index.plist
/* com.apple.actool.compilation-results */
/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols-Index.plist
/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.h
/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.swift


CompileAssetCatalogVariant thinned /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/Calculator.app /Users/runner/work/calculator-ios/calculator-ios/App/Assets.xcassets (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    /Applications/Xcode_16.4.app/Contents/Developer/usr/bin/actool /Users/runner/work/calculator-ios/calculator-ios/App/Assets.xcassets --compile /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_output/thinned --output-format human-readable-text --notices --warnings --export-dependency-info /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_dependencies_thinned --output-partial-info-plist /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/assetcatalog_generated_info.plist_thinned --app-icon AppIcon --compress-pngs --enable-on-demand-resources YES --development-region en --target-device iphone --minimum-deployment-target 17.0 --platform iphoneos

SwiftDriver Calculator normal arm64 com.apple.xcode.tools.swift.compiler (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    builtin-SwiftDriver -- /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/swiftc -module-name Calculator -O -whole-module-optimization -enforce-exclusivity\=checked @/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.SwiftFileList -enable-bare-slash-regex -enable-experimental-feature DebugDescriptionMacro -sdk /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS18.5.sdk -target arm64-apple-ios17.0 -g -module-cache-path /Users/runner/work/calculator-ios/calculator-ios/build/ModuleCache.noindex -Xfrontend -serialize-debugging-options -swift-version 5 -I /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos -F /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos -c -num-threads 3 -Xcc -ivfsstatcache -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/SDKStatCaches.noindex/iphoneos18.5-22F76-a529daf784b3616c7c04a36aeb7f5c05.sdkstatcache -output-file-map /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator-OutputFileMap.json -use-frontend-parseable-output -save-temps -no-color-diagnostics -serialize-diagnostics -emit-dependencies -emit-module -emit-module-path /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.swiftmodule -validate-clang-modules-once -clang-build-session-file /Users/runner/work/calculator-ios/calculator-ios/build/ModuleCache.noindex/Session.modulevalidation -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/swift-overrides.hmap -emit-const-values -Xfrontend -const-gather-protocols-file -Xfrontend /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator_const_extract_protocols.json -Xcc -iquote -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-generated-files.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-own-target-headers.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-target-headers.hmap -Xcc -iquote -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-project-headers.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/include -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources-normal/arm64 -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/arm64 -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources -emit-objc-header -emit-objc-header-path /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator-Swift.h -working-directory /Users/runner/work/calculator-ios/calculator-ios -no-emit-module-separately-wmo

SwiftCompile normal arm64 Compiling\ CalculatorApp.swift,\ CalculatorView.swift,\ Crypto.swift,\ VaultStore.swift,\ VaultView.swift,\ GeneratedAssetSymbols.swift /Users/runner/work/calculator-ios/calculator-ios/App/CalculatorApp.swift /Users/runner/work/calculator-ios/calculator-ios/App/CalculatorView.swift /Users/runner/work/calculator-ios/calculator-ios/App/Crypto.swift /Users/runner/work/calculator-ios/calculator-ios/App/VaultStore.swift /Users/runner/work/calculator-ios/calculator-ios/App/VaultView.swift /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.swift (in target 'Calculator' from project 'Calculator')
Failed frontend command:
/Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/swift-frontend -frontend -c /Users/runner/work/calculator-ios/calculator-ios/App/CalculatorApp.swift /Users/runner/work/calculator-ios/calculator-ios/App/CalculatorView.swift /Users/runner/work/calculator-ios/calculator-ios/App/Crypto.swift /Users/runner/work/calculator-ios/calculator-ios/App/VaultStore.swift /Users/runner/work/calculator-ios/calculator-ios/App/VaultView.swift /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.swift -supplementary-output-file-map /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/supplementaryOutputs-1 -target arm64-apple-ios17.0 -Xllvm -aarch64-use-tbi -enable-objc-interop -stack-check -sdk /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS18.5.sdk -I /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos -F /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos -no-color-diagnostics -g -debug-info-format\=dwarf -dwarf-version\=4 -module-cache-path /Users/runner/work/calculator-ios/calculator-ios/build/ModuleCache.noindex -swift-version 5 -enforce-exclusivity\=checked -O -serialize-debugging-options -const-gather-protocols-file /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator_const_extract_protocols.json -enable-experimental-feature DebugDescriptionMacro -enable-bare-slash-regex -empty-abi-descriptor -validate-clang-modules-once -clang-build-session-file /Users/runner/work/calculator-ios/calculator-ios/build/ModuleCache.noindex/Session.modulevalidation -Xcc -working-directory -Xcc /Users/runner/work/calculator-ios/calculator-ios -resource-dir /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/swift -file-compilation-dir /Users/runner/work/calculator-ios/calculator-ios -Xcc -ivfsstatcache -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/SDKStatCaches.noindex/iphoneos18.5-22F76-a529daf784b3616c7c04a36aeb7f5c05.sdkstatcache -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/swift-overrides.hmap -Xcc -iquote -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-generated-files.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-own-target-headers.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-target-headers.hmap -Xcc -iquote -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-project-headers.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/include -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources-normal/arm64 -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/arm64 -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources -module-name Calculator -frontend-parseable-output -disable-clang-spi -target-sdk-version 18.5 -target-sdk-name iphoneos18.5 -external-plugin-path /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/lib/swift/host/plugins\#/Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server -external-plugin-path /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/local/lib/swift/host/plugins\#/Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/usr/bin/swift-plugin-server -in-process-plugin-server-path /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/swift/host/libSwiftInProcPluginServer.dylib -plugin-path /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/lib/swift/host/plugins -plugin-path /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/local/lib/swift/host/plugins -enable-default-cmo -num-threads 3 -o /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/CalculatorApp.o -o /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/CalculatorView.o -o /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Crypto.o -o /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/VaultStore.o -o /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/VaultView.o -o /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/GeneratedAssetSymbols.o -index-unit-output-path /Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/CalculatorApp.o -index-unit-output-path /Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/CalculatorView.o -index-unit-output-path /Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Crypto.o -index-unit-output-path /Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/VaultStore.o -index-unit-output-path /Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/VaultView.o -index-unit-output-path /Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/GeneratedAssetSymbols.o

CompileSwift normal arm64 (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    
/Users/runner/work/calculator-ios/calculator-ios/App/VaultStore.swift:117:35: warning: reference to captured var 'loaded' in concurrently-executing code; this is an error in the Swift 6 language mode
                self.thumbnails = loaded
                                  ^
/Users/runner/work/calculator-ios/calculator-ios/App/VaultView.swift:219:36: error: value of type 'VaultStore' has no dynamic member 'exportItems' using key path from root type 'VaultStore'
            let urls = await store.exportItems(selected)
                             ~~~~~ ^~~~~~~~~~~
/Users/runner/work/calculator-ios/calculator-ios/App/VaultView.swift:219:30: error: referencing subscript 'subscript(dynamicMember:)' requires wrapper 'EnvironmentObject<VaultStore>.Wrapper'
            let urls = await store.exportItems(selected)
                             ^
                             $
/Users/runner/work/calculator-ios/calculator-ios/App/VaultView.swift:219:36: error: cannot call value of non-function type 'Binding<Subject>'
            let urls = await store.exportItems(selected)
                                   ^

SwiftDriver\ Compilation Calculator normal arm64 com.apple.xcode.tools.swift.compiler (in target 'Calculator' from project 'Calculator')
    cd /Users/runner/work/calculator-ios/calculator-ios
    builtin-Swift-Compilation -- /Applications/Xcode_16.4.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/swiftc -module-name Calculator -O -whole-module-optimization -enforce-exclusivity\=checked @/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.SwiftFileList -enable-bare-slash-regex -enable-experimental-feature DebugDescriptionMacro -sdk /Applications/Xcode_16.4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS18.5.sdk -target arm64-apple-ios17.0 -g -module-cache-path /Users/runner/work/calculator-ios/calculator-ios/build/ModuleCache.noindex -Xfrontend -serialize-debugging-options -swift-version 5 -I /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos -F /Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos -c -num-threads 3 -Xcc -ivfsstatcache -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/SDKStatCaches.noindex/iphoneos18.5-22F76-a529daf784b3616c7c04a36aeb7f5c05.sdkstatcache -output-file-map /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator-OutputFileMap.json -use-frontend-parseable-output -save-temps -no-color-diagnostics -serialize-diagnostics -emit-dependencies -emit-module -emit-module-path /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator.swiftmodule -validate-clang-modules-once -clang-build-session-file /Users/runner/work/calculator-ios/calculator-ios/build/ModuleCache.noindex/Session.modulevalidation -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/swift-overrides.hmap -emit-const-values -Xfrontend -const-gather-protocols-file -Xfrontend /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator_const_extract_protocols.json -Xcc -iquote -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-generated-files.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-own-target-headers.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-all-target-headers.hmap -Xcc -iquote -Xcc /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Calculator-project-headers.hmap -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Products/Release-iphoneos/include -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources-normal/arm64 -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/arm64 -Xcc -I/Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources -emit-objc-header -emit-objc-header-path /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/Objects-normal/arm64/Calculator-Swift.h -working-directory /Users/runner/work/calculator-ios/calculator-ios -no-emit-module-separately-wmo

note: Disabling previews because SWIFT_VERSION is set and SWIFT_OPTIMIZATION_LEVEL=-O, expected -Onone (in target 'Calculator' from project 'Calculator')
** BUILD FAILED **


The following build commands failed:
	SwiftCompile normal arm64 Compiling\ CalculatorApp.swift,\ CalculatorView.swift,\ Crypto.swift,\ VaultStore.swift,\ VaultView.swift,\ GeneratedAssetSymbols.swift /Users/runner/work/calculator-ios/calculator-ios/App/CalculatorApp.swift /Users/runner/work/calculator-ios/calculator-ios/App/CalculatorView.swift /Users/runner/work/calculator-ios/calculator-ios/App/Crypto.swift /Users/runner/work/calculator-ios/calculator-ios/App/VaultStore.swift /Users/runner/work/calculator-ios/calculator-ios/App/VaultView.swift /Users/runner/work/calculator-ios/calculator-ios/build/Build/Intermediates.noindex/Calculator.build/Release-iphoneos/Calculator.build/DerivedSources/GeneratedAssetSymbols.swift (in target 'Calculator' from project 'Calculator')
	CompileSwift normal arm64 (in target 'Calculator' from project 'Calculator')
	Building project Calculator with scheme Calculator and configuration Release
(3 failures)
```
