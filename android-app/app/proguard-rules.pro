# LutzNode Hardened R8 / ProGuard Rules
-repackageclasses 'l'
-allowaccessmodification
-overloadaggressively

# Strip debug/verbose logging in release builds
-assumenosideeffects class android.util.Log {
    public static boolean isLoggable(java.lang.String, int);
    public static int v(...);
    public static int d(...);
    public static int i(...);
}

# Preserve AndroidManifest entry points
-keep public class com.lutznode.app.MainActivity
-keep public class com.lutznode.app.service.LutzServerService

# Preserve WebView JavascriptInterface callbacks
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepattributes *Annotation*

# Preserve ViewBinding static inflate entry points
-keepclassmembers class * implements androidx.viewbinding.ViewBinding {
    public static *** inflate(...);
}

-keepattributes SourceFile,LineNumberTable
