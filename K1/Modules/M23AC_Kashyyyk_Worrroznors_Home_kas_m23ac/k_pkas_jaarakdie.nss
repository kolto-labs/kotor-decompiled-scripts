#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void sub2(int intParam1);

void sub2(int intParam1) {
	if ((intParam1 == 1) || (intParam1 == 0)) {
		UT_SetPlotBooleanFlag(GetArea(OBJECT_SELF), SW_PLOT_BOOLEAN_01, intParam1);
	}
	return;
}

void main() {
	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
	SetJaarakDeadGlobal(1);
	sub2(0);
	ActionPauseConversation();
	DelayCommand(3.0, SetGlobalFadeIn(0.0, 3.0, 0.0, 0.0, 0.0));
	DelayCommand(3.0, ActionResumeConversation());
}
