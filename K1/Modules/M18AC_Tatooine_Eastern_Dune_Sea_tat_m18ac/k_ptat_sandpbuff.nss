#include "k_inc_generic"

void main() {
	DelayCommand(0.5, ExecuteScript("k_def_buff", OBJECT_SELF, 0xFFFFFFFF));
	SetNPCAIStyle(OBJECT_SELF, 4);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
