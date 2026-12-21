#include "k_inc_tar"

void main() {
	TAR_MarkForCleanup(OBJECT_SELF);
	if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
		SetDialogPlaceableCamera(4);
	}
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionMoveToObject(GetNearestObjectByTag("tar10_wpkandonwalk", OBJECT_SELF, 1), 0, 1.0);
	ActionResumeConversation();
}
