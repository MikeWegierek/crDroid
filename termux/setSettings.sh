#!/data/data/com.termux/files/usr/bin/bash 

# 25.07.17
# 25.09.17


system="settings put system"
secure="settings put secure"
global="settings put global"

brd="=com.android.inputmethod.latin/.LatinIME:com.usr.dict.mgr/.DummyInputMethodService:com.llamalab.automate/.AutomateInputMethodService:com.google.android.tts/com.google.android.apps.speech.tts.googletts.settings.asr.voiceime.VoiceInputMethodService:org.futo.inputmethod.latin/.LatinIME:org.kde.kdeconnect_tp/org.kde.kdeconnect.Plugins.RemoteKeyboardPlugin.RemoteKeyboardService:com.farmerbb.taskbar/.service.DisableKeyboardService"
# accessibility_shortcut_target_service
cut="com.isaiasmatewos.texpand/com.isaiasmatewos.texpand.core.TexpandAccessibilityService:io.github.sds100.keymapper/io.github.sds100.keymapper.system.accessibility.MyAccessibilityService"

# enabled_accessibility_services
srv="com.teslacoilsw.launcher/com.teslacoilsw.launcher.NovaAccessibilityService:com.llamalab.automate/com.llamalab.automate.AutomateAccessibilityService:io.github.sds100.keymapper/io.github.sds100.keymapper.system.accessibility.MyAccessibilityService:eu.toneiv.ubktouch/eu.toneiv.ubktouch.service.AccessibleService:com.x8bit.bitwarden/com.x8bit.bitwarden.Accessibility.AccessibilityService:com.farmerbb.taskbar/com.farmerbb.taskbar.service.PowerMenuService:com.celzero.bravedns/com.celzero.bravedns.util.BackgroundAccessibilityService:org.kde.kdeconnect_tp/org.kde.kdeconnect.Plugins.MouseReceiverPlugin.MouseReceiverService:com.termux.x11/com.termux.x11.utils.KeyInterceptor:ru.maximoff.apktool/ru.maximoff.apktool.service.ActivityDetectingService:com.isaiasmatewos.texpand/com.isaiasmatewos.texpand.core.TexpandAccessibilityService:com.franco.kernel/com.franco.kernel.services.ForegroundAppDetectionService:eu.darken.sdmse/eu.darken.sdmse.automation.core.AutomationService"

# accessibility_button_targets
btn="com.franco.kernel/com.franco.kernel.services.ForegroundAppDetectionService:com.x8bit.bitwarden/com.x8bit.bitwarden.Accessibility.AccessibilityService:com.llamalab.automate/com.llamalab.automate.AutomateAccessibilityButtonService:eu.toneiv.ubktouch/eu.toneiv.ubktouch.service.AccessibleService:com.celzero.bravedns/com.celzero.bravedns.util.BackgroundAccessibilityService"


apply() {
	echo -e "\t$3\t\t$2"
	$1 "$2" "$3"
}

echo -e "\n\t==============================   ☬ Accessibility ☬   =========\n"
apply "$secure" accessibility_enable     		 	       	                 	"1"
apply "$secure" accessibility_button_mode  		          	         	"2"
apply "$secure" accessibility_floating_menu_opacity 	           	"1"
apply "$secure" accessibility_floating_menu_size		  	      	   "1"

$secure enabled_accessibility_services		                      	 			"$srv"
$secure accessibility_button_targets					    	 	 		        "$btn"
$global accessibility_shortcut_target_service    				 		      "$cut"

$secure enabled_input_methods 										 			  "$brd"

echo -e "\n\t==============================   ☬ Interface ☬   ============\n"
apply "$system" font_scale								 		  		  			"0.95" # 0.85=fucks QS
apply "$global" window_animation_scale					  	 			"0.15" # 0.25
apply "$global" transition_animation_scale					    			"0.15"
apply "$global" animator_duration_scale					 			   	"0.15" # FF logo spin speed — 0.05=padaczka, 0.3=looks normal
apply "$system" on_the_go_alpha				  		 						 "0.75"
apply "$system" screen_brightness   						 						 "255"
apply "$system" screen_brightness_mode	   		 						 "0"

echo -e "\n\t==============================   ☬ Amalgamat ☬   ============\n"
apply "$global" development_settings_enabled			  		   	"1"
apply "$system" force_desktop_mode_on_external_displays   	"1" 
apply "$global" enable_non_resizable_multi_window	  	 		"1"
apply "$global" enable_freeform_support			 					  	"1"
apply "$global" force_resizable_activities										"1"
#apply "$system" force_full_screen_cutout_apps						    ""
apply "$global" tether_offload_disabled			 				  	 	 "1"
#apply "$global" verifier_verify_adb_installs 		 						"1"
apply "$secure" tethering_allow_vpn_upstreams 				   		"1"
apply "$secure" usb_audio_automatic_routing_disabled 	 		"1"
#apply "$global" debug_view_attributes		    							 "1"
#apply "$global" low_power_sticky 				 					 			"0"
apply "$global" stay_on_while_plugged_in								 	"0"
#apply "$system" restart_nap_after_start	 		 					 	 "1"          
apply "$global" default_restrict_background_data   					"1"
apply "$secure" camera_disabled 							   		  			"0"
#apply "$global" doze_enabled 									  	 			"0"
#apply "$global" doze_on_charge			  						 			 "0"
#apply "$secure" doze_pick_up_gesture									 	 "0"
apply "$secure" lock_to_app_exit_locked 							 	  	"0"
apply "$secure" odi_captions_enabled									    	 "0"
#apply "$secure" lockscreen.disabled                  				 		     "0"
#apply "$secure" sysui_volume_down_silent		 			  		 	"0"
#apply "$secure" sysui_volume_up_silent			   	 					 "1"
apply "$global" mobile_data   			   			 		 			 		"1"
apply "$global" mobile_data1   						  						  	 "1"
apply "$global" mobile_data2   			     			     			 		 "0"

echo -e "\n\t==============================   ☬ QuikTiles ☬   ============\n"
apply "$secure" sysui_qs_fancy_anim 											  "1"
apply "$secure" sysui_qs_move_whole_rows       					          "1"
apply "$system" qqs_layout_rows   			       							    "2"	
apply "$system" qs_layout_columns								 		     	"7"
apply "$system" qs_layout_rows								 			        	"6"
#apply "$system" qs_show_battery_percent					  			   "1"
apply "$system" qs_tile_animation_duration									"2"
apply "$system" qs_tile_label_hide		    										"1" #1  → 10
#apply "$system" qs_tile_label_size			  							 	 	"9"
#apply "$system" qqs_tile_label_size			 							  	 	""
apply "$system" qs_transparency			      						    	 	"60"     #75.45.95
apply "$secure" secure_lockscreen_qs_disabled 								"1"

echo -e "\n\t==============================   ☬ AudioVisual ☬   ===========\n"
apply "$system" volume_dialog_dismiss_timeout 			  			"3500"
apply "$system" volume_alarm_bt_sco					      			  	 "75"
apply "$system" volume_alarm_speaker 						    	 		"55"
apply "$system" volume_music_bt_a2dp					   		 		 "100"
apply "$system" volume_music_bt_sco					   				  	 "0"
apply "$system" volume_music_earpiece					     				 "50" #20
apply "$system" volume_music_headphone   			 					 "50" #20
apply "$system" volume_music_speaker			 		     	 			 "15"
apply "$system" volume_notification_bt_sco 		                       	"1"
apply "$system" volume_notification_headphone			  			 "2"
apply "$system" volume_notification_speaker         					      "2"
apply "$system" volume_ring_bt_sco 		   									"10"
apply "$system" volume_ring_speaker			 						 		 "10"
apply "$system" volume_voice_bt_a2dp 						 			"100"
apply "$system" volume_voice_bt_sco 		  								"10" 					#10
apply "$system" volume_voice_headphone	   			  			 "60"					 #20
apply "$system" volume_voice_speaker 		 					  		"50" #
apply "$system" volume_system					    							 "100" #10
apply "$system" volume_voice_earpiece									 "100" 
apply "$secure" max_music_volume 									 		"100"	#50
apply "$system" max_music_volume 			           					"50"	# division of volume panel
apply "$system" max_call_volume 			  									"20"    #20
apply "$system" max_alarm_volume												  "10" #20
apply "$system" multi_audio_focus_enabled            			     "1"
apply "$global" pulse_custom_div				 								 "2"
apply "$global" pulse_custom_fudge_factor							 "3"
apply "$global" pulse_custom_dimen							   	 "1"
apply "$global" pulse_filled_block_size						  	 "5"  #10 → 20 → 30 → 50
apply "$global" pulse_on_new_tracks	   	  						 		 "1"
apply "$global" pulse_empty_block_size       			             "2"


echo -e "\n\t================================================================\n"
#echo -e "\n\t\t===========   ☬ It is done. ☬   ===========\n"

#$secure enabled_notification_listeners	            	"$lst"
#$system sensor_blocked_app				      	  	"$sor"
#$global screenshot_save_directory				         "/storage/emulated/0/Download/"



#lst="com.teslacoilsw.launcher/com.teslacoilsw.launcher.notificationlistener.NotificationListener:com.termux.api/com.termux.api.apis.NotificationListAPI\$NotificationService:com.llamalab.automate/com.llamalab.automate.AutomateNotificationListenerServiceKitKat:com.android.launcher3/com.android.launcher3.notification.NotificationListener:io.github.sds100.keymapper/io.github.sds100.keymapper.system.notifications.NotificationReceiver:com.samruston.buzzkill/com.samruston.buzzkill.background.service.NotificationService:eu.toneiv.ubktouch/eu.toneiv.ubktouch.service.NotificationListener"
#sor="" 

