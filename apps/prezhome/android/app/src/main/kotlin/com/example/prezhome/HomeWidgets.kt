package com.example.prezhome

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

// Widgets de la pantalla de inicio además de "Hoy". Los textos (ya
// traducidos) los guarda la app en services/home_screen_widget.dart; al
// tocarlos, la app abre la pantalla de su enlace (prezhome://compra…).

private fun open(context: Context, link: String) =
    HomeWidgetLaunchIntent.getActivity(
        context,
        MainActivity::class.java,
        Uri.parse("prezhome://$link"),
    )

/** Compra: cuántas cosas faltan y las primeras de la lista. */
class ShoppingWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.shopping_widget).apply {
                setTextViewText(R.id.ws_title, widgetData.getString("ws_title", "PrezHome"))
                setTextViewText(R.id.ws_count, widgetData.getString("ws_count", ""))
                setTextViewText(
                    R.id.ws_items,
                    widgetData.getString("ws_items", null)
                        ?: context.getString(R.string.shopping_widget_empty),
                )
                setOnClickPendingIntent(R.id.ws_root, open(context, "compra"))
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

/** Semana de la casa: siete puntos, rellenos los días que contaron. */
class WeekWidgetProvider : HomeWidgetProvider() {
    private val dots = intArrayOf(
        R.id.ww_d0, R.id.ww_d1, R.id.ww_d2, R.id.ww_d3,
        R.id.ww_d4, R.id.ww_d5, R.id.ww_d6,
    )

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        // "1101000": un carácter por día, de lunes a domingo.
        val days = widgetData.getString("ww_days", "0000000") ?: "0000000"
        val today = widgetData.getInt("ww_today", -1)
        val letters = widgetData.getString("ww_letters", "LMXJVSD") ?: "LMXJVSD"
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.week_widget).apply {
                setTextViewText(R.id.ww_title, widgetData.getString("ww_title", "PrezHome"))
                setTextViewText(R.id.ww_count, widgetData.getString("ww_count", ""))
                for (i in dots.indices) {
                    val done = days.getOrNull(i) == '1'
                    val bg = when {
                        i == today && done -> R.drawable.wid_dot_today_done
                        i == today -> R.drawable.wid_dot_today
                        done -> R.drawable.wid_dot_done
                        else -> R.drawable.wid_dot_empty
                    }
                    setInt(dots[i], "setBackgroundResource", bg)
                    setTextViewText(dots[i], letters.getOrNull(i)?.toString() ?: "")
                }
                setOnClickPendingIntent(R.id.ww_root, open(context, "semana"))
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}

/** Apuntar: un botón para apuntar algo y otro para escanear un ticket. */
class CaptureWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.capture_widget).apply {
                setTextViewText(R.id.wc_add, widgetData.getString("wc_add", "+"))
                setTextViewText(R.id.wc_scan, widgetData.getString("wc_scan", ""))
                setOnClickPendingIntent(R.id.wc_add, open(context, "apuntar"))
                setOnClickPendingIntent(R.id.wc_scan, open(context, "ticket"))
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}
