#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

 void main() {
	object oEntering = GetEnteringObject();
	object oKas23_chuunda_01 = GetObjectByTag("kas23_chuunda_01", 0);
	if ((((UT_GetTalkedToBooleanFlag(oKas23_chuunda_01) == FALSE) || (GetHelpedFreyyrGlobal() == 1)) || (GetFreyyrDeadGlobal() == 1)) && GetIsPC(oEntering)) {
		AssignCommand(oKas23_chuunda_01, ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", ""));
	}
 }
