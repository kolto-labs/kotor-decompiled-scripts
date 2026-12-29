#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("601DAN_Dead_Merc", 1);
	if ((GetGlobalNumber("601DAN_Dead_Merc") > 50)) {
		AurPostString("MILITIA HAS BEGUN RETREAT SEQUENCE", 5, 21, 10.0);
		SetGlobalNumber("601DAN_Battle_Mili", 2);
		ExecuteScript("a_mil_retreat", GetFirstPC(), 0xFFFFFFFF);
	}
}
