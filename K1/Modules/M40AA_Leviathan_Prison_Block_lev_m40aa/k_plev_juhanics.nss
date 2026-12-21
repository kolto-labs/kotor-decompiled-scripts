#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	object oLev40_jutalker = GetObjectByTag("lev40_jutalker", 0);
	object oLev40_jutech = GetObjectByTag("lev40_jutech", 0);
	Db_PostString("JUHANI PLOT", 5, 5, 5.0);
	if (((IsObjectPartyMember(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (GetGlobalNumber("Lev_Escape") == 5))) {
		Db_PostString("START JUHANI PLOT", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(oLev40_jutalker, ActionStartConversation(oLev40_jutalker, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
