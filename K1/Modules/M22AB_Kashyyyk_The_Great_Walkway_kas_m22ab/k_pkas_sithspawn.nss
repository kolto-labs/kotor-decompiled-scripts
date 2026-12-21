#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	int int1 = ((GetLevelByPosition(1, oPC) + GetLevelByPosition(2, oPC)) + GetLevelByPosition(3, oPC));
	if ((int1 > 11)) {
		GN_SetSpawnInCondition(SW_FLAG_BOSS_AI, 1);
	}
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
