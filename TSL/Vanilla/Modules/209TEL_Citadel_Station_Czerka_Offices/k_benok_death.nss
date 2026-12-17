#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	if ((GetGlobalNumber("207TEL_Benok") == 0)) {
		SetGlobalNumber("207TEL_Benok", 3);
	}
}
