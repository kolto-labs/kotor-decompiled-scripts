#include "k_inc_generic"
#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DIALOGUE);
	if (GetLocalNumber(OBJECT_SELF, 27) == 2) {
		AurPostString("k_prot_dialogue", 5, 3, 1.0);
		ClearAllActions();
		GN_WalkWayPoints();
	}
}
