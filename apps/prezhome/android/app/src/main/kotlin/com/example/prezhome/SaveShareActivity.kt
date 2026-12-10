package com.example.prezhome

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import org.json.JSONArray

// "Compartir → Guardar en PrezHome": apunta el enlace sin abrir la app, así no
// se sale de TikTok/Instagram/YouTube. Al abrir PrezHome, MainActivity se los
// da a Flutter (canal prezhome/share, método "pending") para importarlos.
class SaveShareActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val text = intent?.takeIf { it.action == Intent.ACTION_SEND }
            ?.getStringExtra(Intent.EXTRA_TEXT)?.trim()
        if (!text.isNullOrEmpty()) {
            SavedShares.add(this, text)
            Toast.makeText(this, R.string.share_saved_toast, Toast.LENGTH_LONG).show()
        }
        finish()
    }
}

object SavedShares {
    private const val PREFS = "prezhome_share"
    private const val KEY = "pending"

    fun add(context: Context, text: String) {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val list = JSONArray(prefs.getString(KEY, "[]"))
        list.put(text)
        prefs.edit().putString(KEY, list.toString()).apply()
    }

    // Devuelve lo guardado y lo borra: Flutter lo conserva hasta importarlo.
    fun take(context: Context): List<String> {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val list = JSONArray(prefs.getString(KEY, "[]"))
        prefs.edit().remove(KEY).apply()
        return (0 until list.length()).map { list.getString(it) }
    }
}
