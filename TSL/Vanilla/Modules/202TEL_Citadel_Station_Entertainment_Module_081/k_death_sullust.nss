#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if (GetLocalBoolean(OBJECT_SELF, 31)) {
		ExecuteScript("a_gbl_react", OBJECT_SELF, 0);
	}
}
