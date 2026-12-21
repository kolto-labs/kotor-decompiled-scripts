#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetIsPC(oEntering) && (GetGlobalNumber("LEV_ESCAPE") == 5)) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		object oLev40_juhjedi = CreateObject(1, "lev40_juhjedi", GetLocation(GetObjectByTag("lev40_wpjedi", 0)), 0);
		if (GetIsObjectValid(oLev40_juhjedi)) {
			Db_PostString("GOOD JEDI", 5, 5, 5.0);
		}
		else {
			Db_PostString("BAD JEDI", 5, 5, 5.0);
		}
		AssignCommand(oLev40_juhjedi, ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
