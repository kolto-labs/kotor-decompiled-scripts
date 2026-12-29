#include "k_inc_utility"
#include "k_inc_generic"

int sub2();

int sub2() {
	return (GetGlobalNumber("unk_redvill") == 99);
}

void main() {
	object oEntering = GetEnteringObject();
	object oNearestRedrakata422;
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (!sub2())) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oNearestRedrakata422 = GetNearestObjectByTag("redrakata422", oEntering, 1);
		AssignCommand(oNearestRedrakata422, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
