#include "k_inc_unk"

void main() {
	object oEntering = GetEnteringObject();
	object oNearestRedrakata422;
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (!UNK_GetRedRakataHostile()))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		oNearestRedrakata422 = GetNearestObjectByTag("redrakata422", oEntering, 1);
		AssignCommand(oNearestRedrakata422, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
