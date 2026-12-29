#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	AssignCommand(GetObjectByTag("C6E3", 0), ActionJumpToObject(GetObjectByTag("wp_c6e3_1", 0), 1));
}
