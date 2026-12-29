#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	Db_PostString("SHIP FIXED", 5, 5, 5.0);
	if ((((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && (GetGlobalNumber("G_FinalChoice") == 0)) && GetGlobalBoolean("UNK_SHIPPARTS"))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		DelayCommand(2.0, AssignCommand(GetObjectByTag("carth", 0), ActionStartConversation(oEntering, "unk41_carth", 0, 0, 1, "", "", "", "", "", "")));
	}
}
