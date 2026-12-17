#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oTar03_calotalker = GetObjectByTag("tar03_calotalker", 0);
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (!GetGlobalBoolean("Tar_SwoopRace")))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(oTar03_calotalker, ActionStartConversation(oTar03_calotalker, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
