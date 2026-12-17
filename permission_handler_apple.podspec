Pod::Spec.new do |s|
  s.name             = 'permission_handler_apple'
  s.version          = '9.4.7'
  s.summary          = 'Permission plugin for Flutter.'
  s.description      = 'Permission plugin for Flutter.'
  s.homepage         = 'https://github.com/baseflowit/flutter-permission-handler'
  s.license          = { :file => 'LICENSE' }
  s.author           = { 'Baseflow' => 'hello@baseflow.com' }
  s.source           = { :path => '.' }
  
  # iOS
  s.ios.deployment_target = '11.0'
  s.ios.dependency 'Flutter'
  s.ios.source_files = 'ios/Classes/**/*'
  s.ios.public_header_files = 'ios/Classes/**/*.h'
  s.ios.resource_bundles = {'permission_handler_apple_privacy' => ['ios/Resources/PrivacyInfo.xcprivacy']}
  
  # macOS
  s.osx.deployment_target = '10.14'
  s.osx.dependency 'FlutterMacOS'
  s.osx.source_files = 'macos/Classes/**/*'
  s.osx.public_header_files = 'macos/Classes/**/*.h'
  
  s.pod_target_xcconfig = { 'GCC_PREPROCESSOR_DEFINITIONS' => 'PERMISSION_EVENTS=1 PERMISSION_EVENTS_FULL_ACCESS=1 PERMISSION_REMINDERS=1' }
end
