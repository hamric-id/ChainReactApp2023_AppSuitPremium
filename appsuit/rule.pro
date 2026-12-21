# 1. Default AppSuit options
-use_api_desugar
-use_d8
-sync_lib_proguard_rules
-obfuscate_with_proguard
-dumpprofile proguard
-enable_r8_optimization
-sync_keep_to_r8
-reflect_flow_target_all
-logout_std
-rule_suggest
-rule_suggest_detail

# 2. Keep -no_remove_logging out for release builds
# -no_remove_logging

# 3. Baseline library / Android component exclusions
-keep class android.** { *; }
-keep class androidx.** { *; }
-keep class kotlin.** { *; }
-keep class kotlinx.** { *; }
-keep class com.google.** { *; }
-keep class okhttp3.** { *; }
-keep class okio.** { *; }
-keep class retrofit2.** { *; }
-keep class com.facebook.** { *; }
-keep class * extends android.app.Activity
-keep class * extends android.app.Application
-keep class * extends android.app.Service
-keep class * extends android.content.BroadcastReceiver
-keep class * extends android.content.ContentProvider
-keep class * extends androidx.lifecycle.ViewModel
-keepclasseswithmembernames class * { native <methods>; }