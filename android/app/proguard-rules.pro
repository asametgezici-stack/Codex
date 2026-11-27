# NOT: Flutter, Firebase, Play Services, WorkManager, OkHttp, Kotlin ve çoğu eklenti
# kendi "consumer" ProGuard kurallarını getirir. Geniş "-keep class x.** { *; }" ve
# "-keepnames class **" kuralları kod karartmayı (obfuscation) ve küçültmeyi devre dışı
# bırakır; Play Console "DEX kod optimizasyonu" uyarısının sebebi buydu.
# Burada SADECE gerçekten gereken dar kurallar tutulur.

# Flutter & Eklentiler (Platform Channel ve MethodChannel iletişimi için korunur)
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Flutter Embedding
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.embedding.engine.** { *; }
-keep class io.flutter.embedding.android.** { *; }
-dontwarn com.google.android.play.core.**
-dontwarn io.flutter.embedding.engine.deferredcomponents.**

# Google Play Services, Firebase & Google Sign-In
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**



# Reflection / hata ayıklama öznitelikleri
-keepattributes Signature,*Annotation*,EnclosingMethod,InnerClasses,MethodParameters
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile

# @Keep ile işaretlenmiş her şey korunur
-keep @androidx.annotation.Keep class * { *; }
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <methods>;
}
-keepclasseswithmembers class * {
    @androidx.annotation.Keep <fields>;
}

# Enum
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Native (JNI) metotları isimleriyle kalmalı
-keepclasseswithmembernames,includedescriptorclasses class * {
    native <methods>;
}

# Gson (flutter_local_notifications TypeToken kullanır)
-keep class com.google.gson.reflect.TypeToken { *; }
-keep class * extends com.google.gson.reflect.TypeToken
-keepclassmembers,allowobfuscation class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# FFmpegKit — native kod Java callback'lerini isimle arar (beyaz ekran sebebiydi)
-keep class com.antonkarpenko.ffmpegkit.** { *; }
-keep class com.arthenica.ffmpegkit.** { *; }
-keep class com.arthenica.smartexception.** { *; }
-dontwarn com.antonkarpenko.ffmpegkit.**
-dontwarn com.arthenica.**

# WebRTC (JNI ile Java sınıflarına erişir)
-keep class org.webrtc.** { *; }
-keep class com.cloudwebrtc.webrtc.** { *; }
-dontwarn org.webrtc.**

# MediaPipe GenAI / LLM Inference (JNI + protobuf)
-keep class com.google.mediapipe.** { *; }
-dontwarn com.google.mediapipe.**
-dontwarn com.google.protobuf.**

# Image Cropper / UCrop
-dontwarn com.yalantis.ucrop.**

# Eksik opsiyonel bağımlılık uyarıları
-dontwarn okhttp3.**
-dontwarn okio.**
-dontwarn kotlinx.coroutines.**
-dontwarn kotlin.**