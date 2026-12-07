package com.codex.story.official

import android.content.ContentProvider
import android.content.ContentValues
import android.database.Cursor
import android.net.Uri
import android.util.Log
import com.google.firebase.FirebaseApp
import com.google.firebase.FirebaseOptions

/**
 * Initializes the [DEFAULT] FirebaseApp directly from compiled codex-dd290 options
 * instead of Android XML string resources. This guarantees Google Play's language
 * translation splits (e.g., split_config.tr.apk / split_config.ar.apk) can never
 * override google_api_key / google_app_id / project_id with legacy project strings.
 */
class CodexFirebaseInitProvider : ContentProvider() {

    override fun onCreate(): Boolean {
        val ctx = context?.applicationContext ?: return false
        try {
            val options = FirebaseOptions.Builder()
                .setApplicationId("1:643595869247:android:58c080b8645cd54663ec8a")
                .setApiKey("AIzaSyDNLP3IND4JpBZ0dfEZZadbvNc3-lewef8")
                .setProjectId("codex-dd290")
                .setGcmSenderId("643595869247")
                .setStorageBucket("codex-dd290.firebasestorage.app")
                .build()

            if (FirebaseApp.getApps(ctx).isEmpty()) {
                FirebaseApp.initializeApp(ctx, options)
                Log.i("CodexFirebaseInit", "Initialized [DEFAULT] FirebaseApp with codex-dd290")
            }
        } catch (t: Throwable) {
            Log.e("CodexFirebaseInit", "Failed to initialize FirebaseApp", t)
        }
        return false
    }

    override fun query(
        uri: Uri,
        projection: Array<out String>?,
        selection: String?,
        selectionArgs: Array<out String>?,
        sortOrder: String?
    ): Cursor? = null

    override fun getType(uri: Uri): String? = null
    override fun insert(uri: Uri, values: ContentValues?): Uri? = null
    override fun delete(uri: Uri, selection: String?, selectionArgs: Array<out String>?): Int = 0
    override fun update(
        uri: Uri,
        values: ContentValues?,
        selection: String?,
        selectionArgs: Array<out String>?
    ): Int = 0
}
