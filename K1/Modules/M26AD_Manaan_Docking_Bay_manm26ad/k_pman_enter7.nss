#include "k_inc_utility"

void main() {
	if ((GetEnteringObject() == GetPartyMemberByIndex(0))) {
		if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 5) == 0)) {
			AssignCommand(GetObjectByTag("camera7", 0), ActionStartConversation(GetPCSpeaker(), "man26_exit7", 0, 0, 1, "", "", "", "", "", ""));
			SetGlobalBoolean("MAN_ENTER", 0);
			UT_SetPlotBooleanFlag(OBJECT_SELF, 5, 1);
		}
		else {
			SetGlobalBoolean("MAN_ENTER", 0);
			BarkString(OBJECT_INVALID, 32294);
		}
	}
}
