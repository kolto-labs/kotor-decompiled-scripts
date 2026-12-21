#include "k_inc_generic"
#include "k_inc_debug"
#include "k_inc_tres_old"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	PlaceCritterTreasure(OBJECT_SELF, (Random(4) - 2), 0);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	if ((GetTag(OBJECT_SELF) == "roy_sold_pc")) {
		SetLocalBoolean(OBJECT_SELF, 40, 1);
	}
	if ((GetGlobalNumber("500OND_DarkSide_Iziz") == 1)) {
		ChangeToStandardFaction(OBJECT_SELF, 1);
	}
}
