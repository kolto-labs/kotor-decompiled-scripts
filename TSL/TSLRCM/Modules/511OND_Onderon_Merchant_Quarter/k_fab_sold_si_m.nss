#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	PlaceCritterTreasure(OBJECT_SELF, Random(3), 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetLocalBoolean(OBJECT_SELF, 39, 1);
	object oTo_504 = GetObjectByTag("To_504", 0);
	if (GetLocalBoolean(oTo_504, 41)) {
		DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0);
	}
}
