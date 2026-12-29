#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oTar11_csvulkar = GetObjectByTag("tar11_csvulkar", 0);
	object oTar11_wpcsvulkar = GetObjectByTag("tar11_wpcsvulkar", 0);
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
	sub1(oTar11_csvulkar);
	AssignCommand(oTar11_csvulkar, ActionMoveToObject(GetFirstPC(), 0, 1.0));
	DelayCommand(9.0, AssignCommand(oTar11_csvulkar, ActionMoveToObject(oTar11_wpcsvulkar, 0, 1.0)));
	DelayCommand(10.0, AssignCommand(GetFirstPC(), ActionMoveToObject(oTar11_wpcsvulkar, 0, 1.0)));
	DelayCommand(11.0, SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0));
	ActionPauseConversation();
	ActionWait(12.0);
	ActionResumeConversation();
}
