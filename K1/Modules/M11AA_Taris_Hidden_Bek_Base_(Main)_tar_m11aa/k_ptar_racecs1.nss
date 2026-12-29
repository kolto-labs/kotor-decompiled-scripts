#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	object oTar11_csbek = GetObjectByTag("tar11_csbek", 0);
	object oTar11_wpcsbek = GetObjectByTag("tar11_wpcsbek", 0);
	sub1(oTar11_csbek);
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
	AssignCommand(oTar11_csbek, ActionMoveToObject(GetFirstPC(), 0, 1.0));
	DelayCommand(10.0, AssignCommand(oTar11_csbek, ActionMoveToObject(oTar11_wpcsbek, 0, 1.0)));
	DelayCommand(11.0, AssignCommand(GetFirstPC(), ActionMoveToObject(oTar11_wpcsbek, 0, 1.0)));
	DelayCommand(13.0, SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0));
	ActionPauseConversation();
	ActionWait(14.0);
	ActionResumeConversation();
}
