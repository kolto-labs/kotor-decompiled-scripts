#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		Db_PostString("CALO CUTSCENE", 5, 5, 5.0);
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetObjectByTag("rodian035", 0), ActionStartConversation(GetObjectByTag("calo032", 0), "", 0, 0, 0, "", "", "", "", "", ""));
	}
}
