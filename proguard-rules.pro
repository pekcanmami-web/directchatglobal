-keep class com.getcapacitor.** { *; }
-keepclassmembers class * {
    public *;
}

-assumenosideeffects class android.util.Log {
    public static *** d(...);
    public static *** e(...);
}