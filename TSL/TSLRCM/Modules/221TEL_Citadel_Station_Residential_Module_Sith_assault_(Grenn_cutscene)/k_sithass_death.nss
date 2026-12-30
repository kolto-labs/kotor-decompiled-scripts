#include "k_inc_switch"

void main() {
	ExecuteScript("k_ai_master", OBJECT_SELF, KOTOR_DEFAULT_EVENT_ON_DEATH);
	IncrementGlobalNumber("221TEL_Sith_Dead", 1);
	if ((GetGlobalNumber("221TEL_Sith_Dead") == 5)) {
		CreateObject(1, "n_tsfoff002", GetLocation(GetObjectByTag("wp_tsf1_sp", 0)), 0);
		CreateObject(1, "n_tsfoff003", GetLocation(GetObjectByTag("wp_tsf2_sp", 0)), 0);
		AssignCommand(GetObjectByTag("tsfoff1", 0), ActionMoveToObject(GetObjectByTag("wp_tsf1_01", 0), 1, 1.0));
		AssignCommand(GetObjectByTag("tsfoff2", 0), ActionMoveToObject(GetObjectByTag("wp_tsf2_01", 0), 1, 1.0));
	}
}
