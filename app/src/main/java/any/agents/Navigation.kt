package any.agents

import androidx.compose.runtime.Composable
import any.agents.ui.chat.ChatScreen
import any.agents.ui.chat.ChatViewModel

@Composable
fun MainNavigation(viewModel: ChatViewModel? = null) {
    if (viewModel != null) {
        ChatScreen(viewModel = viewModel)
    } else {
        ChatScreen()
    }
}
