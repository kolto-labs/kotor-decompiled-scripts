#include "k_inc_utility"

void main() {
	if (((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0) && (GetEnteringObject() == GetPCSpeaker()))) {
		AssignCommand(GetObjectByTag("Ithorak", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", ""));
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	}
}
