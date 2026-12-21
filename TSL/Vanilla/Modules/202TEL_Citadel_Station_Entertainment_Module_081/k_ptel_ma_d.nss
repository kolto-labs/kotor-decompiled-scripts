#include "k_inc_switch"

void main() {
	object oDrdith;
	IncrementGlobalNumber("201TEL_Thugs", 1);
	if ((GetGlobalNumber("201TEL_Thugs") == 6)) {
		IncrementGlobalNumber("201TEL_Thugs", 1);
		oDrdith = GetObjectByTag("201_ith_drd", 0);
		AssignCommand(oDrdith, ActionForceMoveToObject(GetObjectByTag("WP_ITHDRD1", 0), 1, 1.0, 30.0));
		oDrdith = GetObjectByTag("drdith", 0);
		AssignCommand(oDrdith, ActionForceMoveToObject(GetObjectByTag("WP_ITHDRD2", 0), 1, 1.0, 30.0));
		DelayCommand(1.0, AddJournalQuestEntry("restdroid", 20, 0));
	}
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
}
