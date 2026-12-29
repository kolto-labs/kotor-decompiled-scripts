#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetObjectByTag("saulkarath402", 0), ActionStartConversation(GetObjectByTag("saulkarath402", 0), "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
