#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint media_kit_libs_ios_video.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  symlink_dir = File.dirname(__FILE__)
  realpath_dir = File.realpath(File.dirname(__FILE__))
  puts "=========================================================================="
  puts "[media_kit_libs_ios_video] 🌟 Starting automated build execution..."
  puts "[media_kit_libs_ios_video] Symlink dir : #{symlink_dir}"
  puts "[media_kit_libs_ios_video] Realpath dir: #{realpath_dir}"
  
  make_cmd = "cd '#{symlink_dir}' && make"
  puts "[media_kit_libs_ios_video] Executing command: #{make_cmd}"
  success = system(make_cmd)

  if realpath_dir != symlink_dir
    make_cmd_real = "cd '#{realpath_dir}' && make"
    puts "[media_kit_libs_ios_video] Executing realpath command: #{make_cmd_real}"
    system(make_cmd_real)
  end

  if success
    puts "[media_kit_libs_ios_video] ✅ Make executed successfully!"
    [symlink_dir, realpath_dir].uniq.each do |target_dir|
      puts "[media_kit_libs_ios_video] 🔍 Checking frameworks in: #{target_dir}"
      Dir.glob("#{target_dir}/Frameworks/*.xcframework").each do |fw|
        puts "  - Found Framework: #{File.basename(fw)}"
        Dir.glob("#{fw}/*").each do |sub|
          puts "    - Subdir: #{File.basename(sub)}" if File.directory?(sub)
        end
      end
      mpv_symlink_dir = "#{target_dir}/Frameworks/.symlinks/mpv"
      if File.directory?(mpv_symlink_dir)
        puts "[media_kit_libs_ios_video] ✅ Verified .symlinks/mpv directory exists in #{target_dir}!"
        Dir.glob("#{mpv_symlink_dir}/*").each do |sl|
          target = File.readlink(sl) rescue "N/A"
          exists = File.exist?(sl)
          puts "  - Symlink: #{File.basename(sl)} -> #{target} (Valid: #{exists})"
        end
      else
        puts "[media_kit_libs_ios_video] ⚠️ Warning: .symlinks/mpv directory missing in #{target_dir}!"
      end
    end
  else
    puts "[media_kit_libs_ios_video] ❌ Make execution failed! Raising error..."
    raise "[media_kit_libs_ios_video] Fatal: Failed to execute make inside #{symlink_dir}"
  end
  puts "=========================================================================="

  s.name             = 'media_kit_libs_ios_video'
  s.version          = '1.1.5'
  s.summary          = 'iOS dependency package for package:media_kit'
  s.description      = <<-DESC
  iOS dependency package for package:media_kit.
                       DESC
  s.homepage         = 'https://github.com/media-kit/media-kit.git'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Hitesh Kumar Saini' => 'saini123hitesh@gmail.com' }

  s.source           = { :path => '.' }
  s.source_files     = 'media_kit_libs_ios_video/Sources/media_kit_libs_ios_video/**/*.swift'
  s.dependency 'Flutter'
  s.resource_bundles = {
    'media_kit_libs_ios_video_privacy' => ['media_kit_libs_ios_video/Sources/media_kit_libs_ios_video/PrivacyInfo.xcprivacy']
  }

  s.vendored_frameworks = 'Frameworks/*.xcframework'
  s.static_framework = true
  s.frameworks = 'AVFoundation', 'CoreAudio', 'AudioToolbox', 'CoreVideo', 'CoreFoundation', 'CoreMedia', 'Metal', 'VideoToolbox', 'IOSurface', 'QuartzCore'
  s.libraries = 'bz2', 'iconv', 'expat', 'resolv', 'xml2', 'z', 'c++'

  s.platform = :ios, '15.0'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    # Flutter.framework does not contain a i386 slice.
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
  }
  mpv_exported_symbols = %w[
    mpv_abort_async_command mpv_client_api_version mpv_client_id mpv_client_name
    mpv_command mpv_command_async mpv_command_node mpv_command_node_async
    mpv_command_ret mpv_command_string mpv_create mpv_create_client
    mpv_create_weak_client mpv_del_property mpv_destroy mpv_error_string
    mpv_event_name mpv_event_to_node mpv_free mpv_free_node_contents
    mpv_get_property mpv_get_property_async mpv_get_property_osd_string
    mpv_get_property_string mpv_get_time_ns mpv_get_time_us mpv_get_wakeup_pipe
    mpv_hook_add mpv_hook_continue mpv_initialize mpv_load_config_file
    mpv_observe_property mpv_request_event mpv_request_log_messages
    mpv_set_option mpv_set_option_string mpv_set_property mpv_set_property_async
    mpv_set_property_string mpv_set_wakeup_callback mpv_terminate_destroy
    mpv_unobserve_property mpv_wait_async_requests mpv_wait_event mpv_wakeup
    ass_library_init ass_library_done ass_set_message_cb ass_set_extract_fonts
    ass_set_fonts_dir ass_add_font ass_renderer_init ass_renderer_done
    ass_set_frame_size ass_set_storage_size ass_set_shaper ass_set_margins
    ass_set_use_margins ass_set_font_scale ass_set_hinting ass_set_line_spacing
    ass_set_line_position ass_set_fonts ass_new_track ass_free_track
    ass_process_codec_private ass_process_chunk ass_process_data
    ass_flush_events ass_render_frame ass_set_check_readorder ass_set_pixel_aspect
  ]
  mpv_keep_ldflags = mpv_exported_symbols.map { |sym| "-Wl,-u,_#{sym}" }.join(' ')

  s.user_target_xcconfig = {
    'OTHER_LDFLAGS' => "$(inherited) #{mpv_keep_ldflags} -Wl,-export_dynamic",
    'STRIP_STYLE' => 'non-global',
  }
  s.swift_version = '5.0'
end
