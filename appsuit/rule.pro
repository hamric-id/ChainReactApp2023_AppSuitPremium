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
-keep class * extends android.app.Activity
-keep class * extends android.app.Application
-keep class * extends android.app.Service
-keep class * extends android.content.BroadcastReceiver
-keep class * extends android.content.ContentProvider
-keep class * extends androidx.lifecycle.ViewModel
-keepclasseswithmembernames class * { native <methods>; }

# 4. AppSuit loader exclusions
-keepreflect class a.AppSuitDexLoader { *; }
-keepreflect class a.AppSuitDexLoader$* { *; }
-keepstrings class a.AppSuitDexLoader { *; }
-keepstrings class a.AppSuitDexLoader$* { *; }
-keepreflect class **.Dagger* { *; }
-keepreflect class **$** { public final invoke(...); }
-keepreflect class **$** { @androidx.compose.runtime.Composable <methods>;}
-keepreflect class **.** { @androidx.compose.runtime.Composable <methods>;}

# 5. Required exclusions
# Default libraries
-keep class android.** { *; }
-keep class androidx.** { *; }
-keepbare class android.** { *; }
-keepbare class androidx.** { *; }
-keep class org.apache.** { *; }
-keepstrings class org.apache.** { *; }
-keep class kotlin.** { *; }
-keep class kotlinx.** { *; }
-keepstrings class kotlin.** { *; }
-keepstrings class kotlinx.** { *; }
-keep class com.google.** { *; }
-keepreflect class com.google.** { *; }
-keepstrings class com.google.** { *; }
-keepflow class com.google.** { *; }
-keep class javax.** { *; }
-keep class okhttp3.** { *; }
-keepreflect class okhttp3.** { *; }
-keep class okio.** { *; }
-keep class retrofit2.** { *; }
-keep class io.reactivex.** { *; }
-keep class dagger.** { *; }
-keep class org.xmlpull.** { *; }
-keep class butterknife.** { *; }
-keep class jakarta.** { *; }
-keep class com.facebook.** { *; }
-keepreflect class com.facebook.** { *; }
-keep class android.support.v4.app.** { *; }
-keepbare class android.support.v4.app.** { *; }

# Android components and framework conventions
-keep public class * extends android.app.Activity
-keep public class * extends android.app.Application
-keep public class * extends android.app.Service
-keep public class * extends android.content.BroadcastReceiver
-keep public class * extends android.content.ContentProvider
-keep public class * extends android.app.backup.BackupAgentHelper
-keep public class * extends android.preference.Preference
-keep public class * extends android.widget.TextView
-keep class * extends androidx.lifecycle.ViewModel

# Android Auto
-keep public class * extends androidx.car.app.Screen { *; }
-keep public class * extends androidx.car.app.Session { *; }
-keepclassmembers class * { @android.webkit.JavascriptInterface <methods>;}
-keepclassmembers class * extends android.support.v7.app.AppCompatActivity { public void *(android.view.View); }
-keepclassmembers class * extends android.app.Activity { public void *(android.view.View); }
-keepclassmembers enum * {
    values(...);
    valueOf(...);
}