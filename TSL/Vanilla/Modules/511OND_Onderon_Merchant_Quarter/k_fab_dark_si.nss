#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetLocalBoolean(OBJECT_SELF, 38, 1);
	object oTo_504 = GetObjectByTag("To_504", 0);
	if (GetLocalBoolean(oTo_504, 40)) {
		ClearAllActions();
		DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0);
	}
	else {
		PlaceCritterTreasure(OBJECT_SELF, (Random(4) - 2), 0);
	}
	ActionMoveToObject(GetObjectByTag("From_403DXN", 0), 1, 1.0);
}
