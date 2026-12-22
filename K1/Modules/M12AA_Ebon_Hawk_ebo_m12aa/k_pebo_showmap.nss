#include "k_inc_utility"

void main() {
	if (GetGlobalNumber("K_Kotor_Master") != 0 && GetLocalBoolean(OBJECT_SELF, SW_PLOT_HAS_TALKED_TO) == FALSE)
		{
			ActionStartConversation(GetFirstPC(), "ebo_galcam", FALSE, CONVERSATION_TYPE_CINEMATIC, FALSE);
		}
}
