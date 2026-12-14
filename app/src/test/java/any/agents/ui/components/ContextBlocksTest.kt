package any.agents.ui.components

import org.junit.Assert.assertEquals
import org.junit.Test

/** The user-message marker counts the context blocks Any Agent added to a sent prompt (a plain search, no regex). */
class ContextBlocksTest {

    @Test
    fun countsWholeExpansionTagsOnly() {
        assertEquals(0, countContextBlocks("just a prompt"))
        assertEquals(1, countContextBlocks("<anyagent-expansion command=\"\">ctx</anyagent-expansion>\nhi"))
        assertEquals(2, countContextBlocks("<anyagent-expansion>a</anyagent-expansion><anyagent-expansion>b</anyagent-expansion>"))
        // a longer tag name is another tag (as the old `\b` pattern had it); the closing tag is not counted
        assertEquals(0, countContextBlocks("<anyagent-expansions>x</anyagent-expansions>"))
        // at the very end, and before a non-word character
        assertEquals(1, countContextBlocks("text <anyagent-expansion"))
        assertEquals(1, countContextBlocks("<anyagent-expansion-v2>"))
    }
}
