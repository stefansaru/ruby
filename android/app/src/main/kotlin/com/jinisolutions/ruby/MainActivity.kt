package com.jinisolutions.ruby

import android.view.HapticFeedbackConstants
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val VIBRATION_CHANNEL = "com.jinisolutions.ruby/vibration"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // The game's buzzes (APP-UX-018), the way amethyst does it: the
        // view's own haptic feedback with FLAG_IGNORE_GLOBAL_SETTING, so the
        // game's "Vibration" switch decides and not the phone's "touch
        // feedback" setting. Flutter's HapticFeedback obeys that setting,
        // which is off on many phones: there it gave nothing (owner,
        // 2026-12-04: "vibration doesn't work").
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, VIBRATION_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "vibrate" -> {
                        try {
                            val constant = when (call.argument<String>("type")) {
                                // A tap: the faintest tick.
                                "tick" -> HapticFeedbackConstants.CLOCK_TICK
                                // A right placement: a key tap.
                                "light" -> HapticFeedbackConstants.KEYBOARD_TAP
                                // A wrong placement: short and strong.
                                else -> HapticFeedbackConstants.LONG_PRESS
                            }
                            val done = window.decorView.performHapticFeedback(
                                constant,
                                HapticFeedbackConstants.FLAG_IGNORE_GLOBAL_SETTING,
                            )
                            result.success(done)
                        } catch (e: Exception) {
                            result.error("VIBRATION_ERROR", e.message, null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
