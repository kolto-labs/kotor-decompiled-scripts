#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		object oTar04_victalker = GetObjectByTag("tar04_victalker", 0);
		AssignCommand(oTar04_victalker, ActionStartConversation(oTar04_victalker, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
