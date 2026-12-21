#include "k_inc_tar"

void main() {
	object oExiting = GetExitingObject();
	object oCanderous = GetObjectByTag("canderous033", 0);
	if (GetIsPC(oExiting)) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(oCanderous, TAR_PlotMoveObject(GetObjectByTag("tar03_wpnpcext", 0), 0));
	}
}
