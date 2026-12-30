package com.example.flutter_application_1

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelId = "portal_messages"
    private val openInbox = "com.example.flutter_application_1.OPEN_INBOX"
    private var bridge: MethodChannel? = null
    private var pending = false

    override fun configureFlutterEngine(engine: FlutterEngine) {
        super.configureFlutterEngine(engine)
        pending = intent?.action == openInbox
        val manager = getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= 26) {
            manager.createNotificationChannel(NotificationChannel(channelId, "Yeni mesajlar", NotificationManager.IMPORTANCE_HIGH))
        }
        bridge = MethodChannel(engine.dartExecutor.binaryMessenger, "portal/messages")
        bridge?.setMethodCallHandler { call, result ->
            when (call.method) {
                "open" -> { result.success(pending); pending = false }
                "permission" -> {
                    val prefs = getSharedPreferences("alerts", MODE_PRIVATE)
                    if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED &&
                        !prefs.getBoolean("asked", false)) {
                        prefs.edit().putBoolean("asked", true).apply()
                        requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 106)
                    }
                    result.success(null)
                }
                "clear" -> { manager.cancel(106); result.success(null) }
                "show" -> {
                    if (manager.areNotificationsEnabled()) {
                        val target = Intent(this, MainActivity::class.java).setAction(openInbox)
                            .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                        val tap = PendingIntent.getActivity(this, 106, target,
                            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
                        val builder = if (Build.VERSION.SDK_INT >= 26) Notification.Builder(this, channelId)
                            else Notification.Builder(this).setPriority(Notification.PRIORITY_HIGH)
                        val notice = builder.setSmallIcon(android.R.drawable.ic_dialog_email)
                            .setContentTitle("Yeni mesajınız var")
                            .setContentText("Mesajları görmek için dokunun.")
                            .setVisibility(Notification.VISIBILITY_PRIVATE)
                            .setAutoCancel(true).setContentIntent(tap).build()
                        try { manager.notify(106, notice) } catch (_: SecurityException) {}
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.action == openInbox) bridge?.invokeMethod("inbox", null)
    }
}
