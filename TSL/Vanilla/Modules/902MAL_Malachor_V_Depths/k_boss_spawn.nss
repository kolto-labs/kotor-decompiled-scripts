#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_treasure"

// Prototypes
void sub2(int intParam1);

void sub2(int intParam1) {
}

void main() {
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS, 1);
	GN_SetSpawnInCondition(SW_FLAG_AMBIENT_ANIMATIONS_MOBILE, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DEATH, 1);
	sub2(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	SetNPCAIStyle(OBJECT_SELF, 15);
	GN_WalkWayPoints();
}
