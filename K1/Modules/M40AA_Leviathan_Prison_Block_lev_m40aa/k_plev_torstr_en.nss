#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	Db_PostString("LET THE TORTURE BEGIN", 5, 5, 10.0);
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetObjectByTag("carth400", 0), ActionStartConversation(GetObjectByTag("saulkarath401", 0), "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
