#include "k_inc_utility"

void main() {
	if ((GetEnteringObject() == GetPartyMemberByIndex(0))) {
		if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 6) == 0)) {
			AssignCommand(GetObjectByTag("camera5", 0), ActionStartConversation(GetPCSpeaker(), "man26_enter5", 0, 0, 1, "", "", "", "", "", ""));
			SetGlobalBoolean("MAN_ENTER", 1);
			UT_SetPlotBooleanFlag(OBJECT_SELF, 6, 1);
		}
		else {
			SetGlobalBoolean("MAN_ENTER", 1);
			BarkString(OBJECT_INVALID, 35120);
		}
	}
}
