#include "k_inc_generic"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1);
	GN_SetSpawnInCondition(SW_FLAG_DYNAMIC_COMBAT_ZONE, 1);
	object oK34_way_shywyrm = GetObjectByTag("k34_way_shywyrm", 0);
	DelayCommand(0.5, ActionMoveToObject(oK34_way_shywyrm, 0, 1.0));
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
