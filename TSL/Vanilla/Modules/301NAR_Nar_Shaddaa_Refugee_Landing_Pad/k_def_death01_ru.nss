#include "k_inc_switch"

void main() {
	object oWp_rutum_exit = GetWaypointByTag("wp_rutum_exit");
	object oExchangeThug1 = GetObjectByTag("ExchangeThug1", 0);
	object oExchangeThug2 = GetObjectByTag("ExchangeThug2", 0);
	AssignCommand(oExchangeThug1, ActionMoveToObject(oWp_rutum_exit, 0, 1.0));
	AssignCommand(oExchangeThug2, ActionMoveToObject(oWp_rutum_exit, 0, 1.0));
	DelayCommand(2.5, DestroyObject(oExchangeThug1, 0.0, 0, 0.0, 0));
	DelayCommand(2.5, DestroyObject(oExchangeThug2, 0.0, 0, 0.0, 0));
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
