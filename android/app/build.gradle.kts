plugins {
    id("com.android.application")
    id("com.google.gms.google-services")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

// Flutter versiya kodlari va nomlarini aniqlash
val flutterVersionCode = project.findProperty("flutterVersionCode")?.toString()?.toInt() ?: 1
val flutterVersionName = project.findProperty("flutterVersionName")?.toString() ?: "1.0"

android {
    namespace = "com.example.onlinetaxi"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.onlinetaxi"
        minSdk = 23
        targetSdk = 34
        versionCode = flutterVersionCode
        versionName = flutterVersionName
    }

    // Java va Kotlin uchun bir xil target belgilash
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = "1.8"
    }
}

flutter {
    source = "../.."
}
