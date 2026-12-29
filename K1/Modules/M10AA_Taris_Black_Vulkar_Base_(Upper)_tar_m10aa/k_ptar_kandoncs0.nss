#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	sub1(OBJECT_SELF);
	if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
		SetDialogPlaceableCamera(4);
	}
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionMoveToObject(GetNearestObjectByTag("tar10_wpkandonwalk", OBJECT_SELF, 1), 0, 1.0);
	ActionResumeConversation();
}
