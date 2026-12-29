#include "k_inc_utility"

void main() {
	object oLev40_hangartalk = GetObjectByTag("lev40_hangartalk", 0);
	if ((!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeOut(0.0, 0.5, 0.0, 0.0, 0.0);
		AssignCommand(oLev40_hangartalk, ActionStartConversation(oLev40_hangartalk, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
