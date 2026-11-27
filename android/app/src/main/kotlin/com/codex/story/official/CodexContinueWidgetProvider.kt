package com.codex.story.official

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import es.antonborri.home_widget.HomeWidgetProvider

class CodexContinueWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.codex_widget)

            val streak = widgetData.getInt("streak", 0)
            val todayMinutes = widgetData.getInt("todayMinutes", 0)
            val targetMinutes = widgetData.getInt("targetMinutes", 25)

            val storyTitle = widgetData.getString("storyTitle", null) ?: "Codex"
            val chapterTitle = widgetData.getString("chapterTitle", null) ?: "Okumaya devam et"
            val deepLink = widgetData.getString("deepLink", null) ?: "codexapp://home"

            // Streak Text
            views.setTextViewText(R.id.widget_streak_title, "🔥 $streak Gün Serisi")
            views.setTextViewText(R.id.widget_today_minutes, "$todayMinutes / $targetMinutes dk")

            // Progress Bar (0 - 100)
            val percent = if (targetMinutes > 0) {
                ((todayMinutes.toFloat() / targetMinutes.toFloat()) * 100).toInt().coerceIn(0, 100)
            } else 0
            views.setProgressBar(R.id.widget_progress_bar, 100, percent, false)

            // Story & Chapter
            views.setTextViewText(R.id.widget_story_title, storyTitle)
            views.setTextViewText(R.id.widget_chapter_title, chapterTitle)

            // Click handling -> deep link to open story or reading screen
            val pendingIntent = HomeWidgetLaunchIntent.getActivity(
                context,
                MainActivity::class.java,
                Uri.parse(deepLink)
            )

            views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)
            views.setOnClickPendingIntent(R.id.widget_action_button, pendingIntent)

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
