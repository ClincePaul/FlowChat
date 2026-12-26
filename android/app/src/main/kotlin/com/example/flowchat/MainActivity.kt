package com.example.flowchat

import android.content.Intent
import android.net.Uri
import android.view.WindowManager
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {

    private val GALLERY_CHANNEL = "flowchat/gallery_launcher"
    private val SEARCH_CHANNEL = "flowchat/search_in_web"
    private val SCREENSHOT_CHANNEL = "flowchat/screenshot_protection"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        /// Gallery launcher channel
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            GALLERY_CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "openImage" -> {
                    val imagePath = call.argument<String>("imagePath")

                    if (imagePath == null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }

                    openImage(imagePath, result)
                }

                else -> result.notImplemented()
            }
        }

        /// Search image in web channel
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            SEARCH_CHANNEL
        ).setMethodCallHandler { call, result ->

            when (call.method) {
                "searchImage" -> {
                    val imagePath = call.argument<String>("path")

                    if (imagePath == null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }

                    searchImage(imagePath, result)
                }

                else -> result.notImplemented()
            }
        }

        /// Screenshot protection channel
MethodChannel(
    flutterEngine.dartExecutor.binaryMessenger,
    SCREENSHOT_CHANNEL
).setMethodCallHandler { call, result ->

    when (call.method) {
        "enable" -> {
            window.setFlags(
                WindowManager.LayoutParams.FLAG_SECURE,
                WindowManager.LayoutParams.FLAG_SECURE
            )

            result.success(null)
        }

        "disable" -> {
            window.clearFlags(
                WindowManager.LayoutParams.FLAG_SECURE
            )

            result.success(null)
        }

        else -> result.notImplemented()
    }
}


    }

    private fun openImage(
        imagePath: String,
        result: MethodChannel.Result
    ) {
        try {
            val imageFile = File(imagePath)

            if (!imageFile.exists()) {
                result.success(false)
                return
            }

            val imageUri: Uri = FileProvider.getUriForFile(
                this,
                "${applicationContext.packageName}.fileprovider",
                imageFile
            )

            val intent = Intent(Intent.ACTION_VIEW).apply {
                setDataAndType(imageUri, "image/*")
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }

            startActivity(
                Intent.createChooser(
                    intent,
                    "Open image with"
                )
            )

            result.success(true)

        } catch (e: Exception) {
            result.success(false)
        }
    }

    private fun searchImage(
        imagePath: String,
        result: MethodChannel.Result
    ) 
    
    {
        try {
            val imageFile = File(imagePath)

            if (!imageFile.exists()) {
                result.success(false)
                return
            }

            val imageUri: Uri = FileProvider.getUriForFile(
                this,
                "${applicationContext.packageName}.fileprovider",
                imageFile
            )

            /// Try sending directly to Google
            val googleIntent = Intent(Intent.ACTION_SEND).apply {
                type = "image/*"
                putExtra(Intent.EXTRA_STREAM, imageUri)
                setPackage("com.google.android.googlequicksearchbox")
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }

            val googleApps = packageManager.queryIntentActivities(
                googleIntent,
                0
            )

            if (googleApps.isNotEmpty()) {
                startActivity(googleIntent)
                result.success(true)
                return
            }

            /// Fallback → Android chooser
            val shareIntent = Intent(Intent.ACTION_SEND).apply {
                type = "image/*"
                putExtra(Intent.EXTRA_STREAM, imageUri)
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }

            startActivity(
                Intent.createChooser(
                    shareIntent,
                    "Search image with"
                )
            )

            result.success(true)

        } catch (e: Exception) {
            result.success(false)
        }
    }
}