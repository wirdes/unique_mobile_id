#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint unique_mobile_id.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'unique_mobile_id'
  s.version          = '0.1.0'
  s.summary          = 'Flutter plugin that returns a stable device identifier across reinstalls.'
  s.description      = <<-DESC
Returns a persistent device identifier. On iOS the value is generated from
identifierForVendor and stored in the system Keychain so it survives
reinstalls. On Android it uses the Widevine DRM unique ID with fallbacks to
Settings.Secure.ANDROID_ID and a random UUID.
                       DESC
  s.homepage         = 'https://github.com/wirdes/unique_mobile_id'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Mert Erim' => 'mert.erim1@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'unique_mobile_id/Sources/unique_mobile_id/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
