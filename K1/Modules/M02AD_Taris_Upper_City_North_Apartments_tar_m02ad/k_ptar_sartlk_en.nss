#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	object oTar02_sarnatalker = GetObjectByTag("tar02_sarnatalker", 0);
	if (((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		Db_PostString("TRIGGER PARTY TALK", 5, 5, 5.0);
		AssignCommand(GetPartyMemberByIndex(0), ClearAllActions());
		AssignCommand(oTar02_sarnatalker, ActionStartConversation(oTar02_sarnatalker, "tar02_sarna021", 0, 0, 0, "", "", "", "", "", ""));
	}
}
