#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	object oLev40_candtalker = GetObjectByTag("lev40_candtalker", 0);
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		Db_PostString("SPEAKING...", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetPartyLeader((-1));
		AssignCommand(oLev40_candtalker, ActionStartConversation(oLev40_candtalker, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
