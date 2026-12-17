#include "k_inc_generic"

void main() {
	GN_SetListeningPatterns();
	GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_ATTACKED, 1);
}
