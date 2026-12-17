Pod::Spec.new do |s|
  s.name             = 'permission_handler_apple'
  s.version          = '9.4.7'
  s.summary          = 'Permission plugin for Flutter.'
  s.description      = 'Permission plugin for Flutter.'
  s.homepage         = 'https://github.com/baseflowit/flutter-permission-handler'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Baseflow' => 'hello@baseflow.com' }
  s.source           = { :path => '.' }
  s.module_name      = 'permission_handler_apple'
  
  s.source_files = 'Classes/**/*'
  s.public_header_files = 'Classes/**/*.h'
  s.osx.deployment_target = '10.14'
  s.dependency 'FlutterMacOS'
  
  s.pod_target_xcconfig = { 'GCC_PREPROCESSOR_DEFINITIONS' => 'PERMISSION_EVENTS=1 PERMISSION_EVENTS_FULL_ACCESS=1 PERMISSION_REMINDERS=1' }
end
