#include "k_inc_utility"

void main() {
	if ((((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0) && (GetEnteringObject() == GetPartyMemberByIndex(0))) && (GetGlobalNumber("K_geno_Ithorak") == 10))) {
		AssignCommand(GetObjectByTag("Vek", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", ""));
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	}
}
