#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 9) == 0)) {
		SetGlobalBoolean("MAN_LOWCOMP", 1);
		ActionStartConversation(GetPartyMemberByIndex(0), "man27_comp02", 0, 0, 0, "", "", "", "", "", "");
	}
}
