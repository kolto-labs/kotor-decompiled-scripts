#include "k_inc_switch"

void main() {
	if ((GetGlobalNumber("302_AngryExchangeThug") > 0)) {
		DecrementGlobalNumber("302_AngryExchangeThug", 1);
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
