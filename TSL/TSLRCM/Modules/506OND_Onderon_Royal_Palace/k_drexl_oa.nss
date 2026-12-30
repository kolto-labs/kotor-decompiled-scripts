#include "k_inc_switch"
#include "k_inc_generic"

void main() {
	if (GetNPCAIStyle(OBJECT_SELF) == 8) {
		GN_RunTurtleAIRoutine(OBJECT_INVALID);
		return;
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_ATTACKED);
}
