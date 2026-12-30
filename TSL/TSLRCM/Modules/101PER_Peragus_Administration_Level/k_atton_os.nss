#include "k_inc_generic"

void main() {
	SetLocalBoolean(OBJECT_SELF, 58, 0);
	SetIsDestroyable(1, 1, 1);
	GN_SetListeningPatterns();
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_PERCEPTION, 1);
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE, 1);
}
