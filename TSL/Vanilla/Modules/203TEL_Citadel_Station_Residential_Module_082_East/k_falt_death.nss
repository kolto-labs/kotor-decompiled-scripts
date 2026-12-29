#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	SetGlobalBoolean("207TEL_Destroy_Falt", 1);
}
