#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_ATTACKED, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	if ((GetTag(OBJECT_SELF) == "Trooper1")) {
		SetIsDestroyable(0, 1, 1);
	}
	else {
		SetIsDestroyable(0, 0, 0);
	}
}
