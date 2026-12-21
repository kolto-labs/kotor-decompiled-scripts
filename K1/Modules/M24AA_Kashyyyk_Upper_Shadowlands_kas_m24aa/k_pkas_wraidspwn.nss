#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", "");
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
