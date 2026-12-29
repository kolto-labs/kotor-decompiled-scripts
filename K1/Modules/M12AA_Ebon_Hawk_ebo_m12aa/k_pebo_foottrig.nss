#include "k_inc_utility"

void main() {
	if (((((GetEnteringObject() == GetFirstPC()) && (GetGlobalNumber("Ebo_Sasha_State") >= 20)) && (GetGlobalNumber("Ebo_Sasha_State") < 40)) && (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0))) {
		AssignCommand(GetNearestObjectByTag("Footsteps1", OBJECT_SELF, 1), ActionStartConversation(GetFirstPC(), "ebo_sashtrig", 0, 0, 0, "", "", "", "", "", "", 0));
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	}
}
