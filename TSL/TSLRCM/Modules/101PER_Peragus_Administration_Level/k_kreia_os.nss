#include "k_inc_generic"

void main() {
	SetIsDestroyable(1, 1, 1);
	GN_SetListeningPatterns();
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_PERCEPTION, 1);
}
