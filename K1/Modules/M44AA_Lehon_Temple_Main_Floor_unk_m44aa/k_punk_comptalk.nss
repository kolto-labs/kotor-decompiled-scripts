#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 9) == 0)) {
		SetGlobalBoolean("UNK_SCOMP", 1);
		UT_MakeNeutral2("unk44_sithptla");
		UT_MakeNeutral2("unk44_sithptlb");
		UT_MakeNeutral2("unk44_sithptlc");
		UT_MakeNeutral2("unk44_sithptld");
		ActionStartConversation(GetPartyMemberByIndex(0), "", 0, 1, 1, "", "", "", "", "", "");
	}
}
