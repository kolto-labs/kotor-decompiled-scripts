#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 1) {
		PlaceTreasureDroid(OBJECT_SELF, (Random(4) - 2), 0);
		SetNPCAIStyle(OBJECT_SELF, 6);
		GN_SetHealPercentage(25);
		GN_SetHealThreshold(60);
		GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
		GN_SetListeningPatterns();
		GN_WalkWayPoints();
	}
	else {
		DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0);
	}
}
