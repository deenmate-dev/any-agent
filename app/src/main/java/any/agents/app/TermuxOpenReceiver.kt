package any.agents.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import any.agents.data.receiver.TermuxOpenReceiver as CoreOpenReceiver

/**
 * Direct any.agents.app.TermuxOpenReceiver implementation for shell scripts
 * (e.g., xdg-open, termux-open) targeting explicit component any.agents.app.TermuxOpenReceiver.
 */
class TermuxOpenReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent?) {
        if (intent == null) return
        CoreOpenReceiver.handleOpen(context, intent)
    }
}
