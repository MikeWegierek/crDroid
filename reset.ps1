# ANDROID SETTINGS
function aset($ns, $key, $val) {
    & adb -s $device shell settings put $ns $key "`"$val`""
}
function aset_root($ns, $key, $val) {
    & adb -s $device shell su -c "settings put $ns `'$key`' `'$val`'"
}

$brd = "com.android.inputmethod.latin/.LatinIME:com.usr.dict.mgr/.DummyInputMethodService:com.llamalab.automate/.AutomateInputMethodService:com.google.android.tts/com.google.android.apps.speech.tts.googletts.settings.asr.voiceime.VoiceInputMethodService:org.futo.inputmethod.latin/.LatinIME:org.kde.kdeconnect_tp/org.kde.kdeconnect.Plugins.RemoteKeyboardPlugin.RemoteKeyboardService:com.farmerbb.taskbar/.service.DisableKeyboardService"
$cut = "com.isaiasmatewos.texpand/com.isaiasmatewos.texpand.core.TexpandAccessibilityService:io.github.sds100.keymapper/io.github.sds100.keymapper.system.accessibility.MyAccessibilityService"
$srv = "com.teslacoilsw.launcher/com.teslacoilsw.launcher.NovaAccessibilityService:com.llamalab.automate/com.llamalab.automate.AutomateAccessibilityService:io.github.sds100.keymapper/io.github.sds100.keymapper.system.accessibility.MyAccessibilityService:eu.toneiv.ubktouch/eu.toneiv.ubktouch.service.AccessibleService:com.x8bit.bitwarden/com.x8bit.bitwarden.Accessibility.AccessibilityService:com.farmerbb.taskbar/com.farmerbb.taskbar.service.PowerMenuService:com.celzero.bravedns/com.celzero.bravedns.util.BackgroundAccessibilityService:org.kde.kdeconnect_tp/org.kde.kdeconnect.Plugins.MouseReceiverPlugin.MouseReceiverService:com.termux.x11/com.termux.x11.utils.KeyInterceptor:ru.maximoff.apktool/ru.maximoff.apktool.service.ActivityDetectingService:com.isaiasmatewos.texpand/com.isaiasmatewos.texpand.core.TexpandAccessibilityService:com.franco.kernel/com.franco.kernel.services.ForegroundAppDetectionService:eu.darken.sdmse/eu.darken.sdmse.automation.core.AutomationService"
$btn = "com.franco.kernel/com.franco.kernel.services.ForegroundAppDetectionService:com.x8bit.bitwarden/com.x8bit.bitwarden.Accessibility.AccessibilityService:com.llamalab.automate/com.llamalab.automate.AutomateAccessibilityButtonService:eu.toneiv.ubktouch/eu.toneiv.ubktouch.service.AccessibleService:com.celzero.bravedns/com.celzero.bravedns.util.BackgroundAccessibilityService"

Write-Host "Applying Android settings..." -ForegroundColor Cyan

# Accessibility
aset_root "secure" "accessibility_enable"                           "1"
aset      "secure" "accessibility_button_mode"                      "2"
aset      "secure" "accessibility_floating_menu_opacity"            "1"
aset      "secure" "accessibility_floating_menu_size"               "1"
aset_root "secure" "enabled_accessibility_services"                 $srv
aset_root "secure" "accessibility_button_targets"                   $btn
aset_root "global" "accessibility_shortcut_target_service"          $cut
aset_root "secure" "enabled_input_methods"                          $brd

# Interface
aset "system" "font_scale"                          "0.95"
aset "global" "window_animation_scale"              "0.15"
aset "global" "transition_animation_scale"          "0.15"
aset "global" "animator_duration_scale"             "0.15"
aset "system" "on_the_go_alpha"                     "0.75"
aset "system" "screen_brightness"                   "255"
aset "system" "screen_brightness_mode"              "0"

# Amalgamat
aset "global" "development_settings_enabled"            "1"
aset "system" "force_desktop_mode_on_external_displays" "1"
aset "global" "enable_non_resizable_multi_window"       "1"
aset "global" "enable_freeform_support"                 "1"
aset "global" "force_resizable_activities"              "1"
aset "global" "tether_offload_disabled"                 "1"
aset "secure" "tethering_allow_vpn_upstreams"           "1"
aset "secure" "usb_audio_automatic_routing_disabled"    "1"
aset "global" "stay_on_while_plugged_in"                "0"
aset "global" "default_restrict_background_data"        "1"
aset "secure" "camera_disabled"                         "0"
aset "secure" "lock_to_app_exit_locked"                 "0"
aset "secure" "odi_captions_enabled"                    "0"
aset "global" "mobile_data"                             "1"
aset "global" "mobile_data1"                            "1"
aset "global" "mobile_data2"                            "0"

# QuickTiles
aset "secure" "sysui_qs_fancy_anim"                 "1"
aset "secure" "sysui_qs_move_whole_rows"            "1"
aset "system" "qqs_layout_rows"                     "2"
aset "system" "qs_layout_columns"                   "7"
aset "system" "qs_layout_rows"                      "6"
aset "system" "qs_tile_animation_duration"          "2"
aset "system" "qs_tile_label_hide"                  "1"
aset "system" "qs_transparency"                     "60"
aset "secure" "secure_lockscreen_qs_disabled"       "1"

# AudioVisual
aset "system" "volume_dialog_dismiss_timeout"       "3500"
aset "system" "volume_alarm_bt_sco"                 "75"
aset "system" "volume_alarm_speaker"                "55"
aset "system" "volume_music_bt_a2dp"                "100"
aset "system" "volume_music_bt_sco"                 "0"
aset "system" "volume_music_earpiece"               "50"
aset "system" "volume_music_headphone"              "50"
aset "system" "volume_music_speaker"                "15"
aset "system" "volume_notification_bt_sco"          "1"
aset "system" "volume_notification_headphone"       "2"
aset "system" "volume_notification_speaker"         "2"
aset "system" "volume_ring_bt_sco"                  "10"
aset "system" "volume_ring_speaker"                 "10"
aset "system" "volume_voice_bt_a2dp"                "100"
aset "system" "volume_voice_bt_sco"                 "10"
aset "system" "volume_voice_headphone"              "60"
aset "system" "volume_voice_speaker"                "50"
aset "system" "volume_system"                       "100"
aset "system" "volume_voice_earpiece"               "100"
aset "secure" "max_music_volume"                    "100"
aset "system" "max_music_volume"                    "50"
aset "system" "max_call_volume"                     "20"
aset "system" "max_alarm_volume"                    "10"
aset "system" "multi_audio_focus_enabled"           "1"
aset "global" "pulse_custom_div"                    "2"
aset "global" "pulse_custom_fudge_factor"           "3"
aset "global" "pulse_custom_dimen"                  "1"
aset "global" "pulse_filled_block_size"             "5"
aset "global" "pulse_on_new_tracks"                 "1"
aset "global" "pulse_empty_block_size"              "2"

Write-Host "Settings applied." -ForegroundColor Green