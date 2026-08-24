#
# This podspec exists for backwards compatibility with CocoaPods users.
# The plugin has migrated to Swift Package Manager. New projects should use SPM.
# See the README for migration instructions.
#
Pod::Spec.new do |s|
  s.name             = 'gigya_flutter_plugin'
  s.version          = '1.0.0'
  s.summary          = 'SAP Gigya Flutter plugin'
  s.description      = <<-DESC
  SAP Gigya Flutter plugin
                       DESC
  s.homepage         = 'https://opensource.sap.com/'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'SAP' => 'ospo@sap.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'gigya_flutter_plugin/Sources/gigya_flutter_plugin/**/*'
  s.dependency 'Flutter'
  s.dependency 'Gigya', '>= 1.8.5'
  s.dependency 'GigyaAuth', '>= 1.1.2'
  s.platform = :ios, '13.0'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
