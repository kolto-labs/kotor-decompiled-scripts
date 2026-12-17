#include "k_inc_utility"

void main() {
	if ((((GetEnteringObject() == GetFirstPC()) && (GetGlobalNumber("DAN_PLANET_PLOT") >= 2)) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0))) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		AssignCommand(GetObjectByTag("Deesra", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0));
	}
}
