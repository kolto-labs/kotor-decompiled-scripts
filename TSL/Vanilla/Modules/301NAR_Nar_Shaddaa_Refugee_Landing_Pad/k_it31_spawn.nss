#include "k_inc_generic"

// Prototypes
void sub2(int intParam1);

void sub2(int intParam1) {
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_WAYPOINT_START_AT_NEAREST, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE_END, 1);
	sub2(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
}
