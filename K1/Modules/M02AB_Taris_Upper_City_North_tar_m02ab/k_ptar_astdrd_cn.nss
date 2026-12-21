#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	if (GN_GetSpawnInCondition(SW_FLAG_EVENT_ON_DIALOGUE)) {
		SignalEvent(OBJECT_SELF, EventUserDefined(1004));
	}
}
