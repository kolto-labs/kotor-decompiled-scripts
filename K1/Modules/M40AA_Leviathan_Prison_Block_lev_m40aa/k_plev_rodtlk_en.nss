#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		AssignCommand(GetObjectByTag("LevRodian", 0), ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
