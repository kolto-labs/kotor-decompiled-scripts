#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oTar03_cander033 = CreateObject(1, "tar03_cander033", GetLocation(GetObjectByTag("tar03_spcander", 0)), 0);
	sub1(oTar03_cander033);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
