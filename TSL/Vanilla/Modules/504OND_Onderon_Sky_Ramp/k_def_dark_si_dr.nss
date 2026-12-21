#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	PlaceTreasureDroid(OBJECT_SELF, (Random(4) - 2), 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	object oTo_502 = GetObjectByTag("To_502", 0);
	if (GetLocalBoolean(oTo_502, 52)) {
		DestroyObject(OBJECT_SELF, 0.0, 1, 0.0, 0);
	}
	else {
		if ((GetStandardFaction(OBJECT_SELF) != 1)) {
			ChangeToStandardFaction(OBJECT_SELF, 2);
		}
	}
}
