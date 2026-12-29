#include "k_inc_switch"
#include "k_inc_generic"

void main() {
	AurPostString("Starting dialogue with Sensor Ball", 5, 7, 5.0);
	GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0);
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DIALOGUE);
}
