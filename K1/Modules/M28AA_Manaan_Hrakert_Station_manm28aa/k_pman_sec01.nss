#include "k_inc_utility"

void main() {
	if ((UT_GetPlotBooleanFlag(OBJECT_SELF, 9) == 0)) {
		ExecuteScript("k_pman_gas07", OBJECT_SELF, 0xFFFFFFFF);
		UT_MakeNeutral2("man28_pdroid");
		UT_MakeNeutral2("man28_pdroid2");
		UT_MakeNeutral2("man28_pdroid3");
		UT_MakeNeutral2("man28_turret01");
		UT_MakeNeutral2("man28_inssel");
		UT_MakeNeutral2("man28_inssel02");
		UT_MakeNeutral2("man28_inssel03");
		UT_MakeNeutral2("man28_inssel04");
		NoClicksFor(0.3);
		DelayCommand(0.1, ActionStartConversation(GetPartyMemberByIndex(0), "k_pman_comp01", 0, 1, 0, "", "", "", "", "", ""));
	}
}
