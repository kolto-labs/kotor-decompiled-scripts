#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 9) == 0)) {
		UT_MakeNeutral2("dan16_sent1");
		UT_MakeNeutral2("dan16_sent2");
		ActionStartConversation(GetPartyMemberByIndex(0), "dan16_comp", 0, 1, 0, "", "", "", "", "", "");
	}
}
