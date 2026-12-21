#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("222TEL_Sith_Dead", 1);
	if ((GetGlobalNumber("222TEL_Sith_Dead") == 6)) {
		AssignCommand(GetObjectByTag("ond_sold", 0), ActionMoveToObject(GetObjectByTag("wp_ondsold1_01", 0), 1, 1.0));
		AssignCommand(GetObjectByTag("ond_sold", 1), ActionMoveToObject(GetObjectByTag("wp_ondsold2_01", 0), 1, 1.0));
		AssignCommand(GetObjectByTag("ond_door", 0), ActionMoveToObject(GetObjectByTag("wp_onddoor_01", 0), 1, 1.0));
		SetLocalBoolean(GetObjectByTag("ond_wound", 0), 36, 0);
		SetLocalBoolean(GetObjectByTag("ond_wound", 0), 38, 1);
		AssignCommand(GetObjectByTag("ond_wound", 0), ActionMoveToObject(GetObjectByTag("wp_ondwound_01", 0), 0, 1.0));
		AddJournalQuestEntry("fuel_sith", 20, 0);
	}
}
