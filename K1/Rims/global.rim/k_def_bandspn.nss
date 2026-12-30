#include "k_inc_generic"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	NoClicksFor(1.2);
	DelayCommand(1.0, ActionStartConversation(GetFirstPC(), "k_h_bandon", 0, 0, 1, "", "", "", "", "", ""));
	GN_WalkWayPoints();
}
