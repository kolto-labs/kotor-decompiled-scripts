#include "k_inc_utility"

void main() {
	object oExiting = GetExitingObject();
	object oCanderous033 = GetObjectByTag("canderous033", 0);
	if (GetIsPC(oExiting)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(oCanderous033, UT_PlotMoveObject(GetObjectByTag("tar03_wpnpcext", 0), 0));
	}
}
