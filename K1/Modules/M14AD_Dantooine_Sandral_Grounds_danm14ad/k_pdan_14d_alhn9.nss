#include "k_inc_dan"

void sub2(int intParam1);

void sub2(int intParam1) {
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE, 1);
	sub2(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	GN_WalkWayPoints();
}
