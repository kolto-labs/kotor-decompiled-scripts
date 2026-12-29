#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetObjectByTag("BulliedMer021", 0), ActionStartConversation(GetObjectByTag("bountyhunt022", 0), "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
