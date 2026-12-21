#include "k_inc_generic"
#include "k_inc_tar_cre"

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_COMBAT_ROUND_END, 1);
	TAR_CreatureActions(TAR_ALPHA_RAKGHOUL);
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
