#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	object oTo_502 = GetObjectByTag("To_502", 0);
	if (GetLocalBoolean(oTo_502, 52)) {
	}
	else {
		if ((GetStandardFaction(OBJECT_SELF) != 1)) {
			ChangeToStandardFaction(OBJECT_SELF, 2);
		}
	}
}
