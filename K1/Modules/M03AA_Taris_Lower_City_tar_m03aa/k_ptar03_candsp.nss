#include "k_inc_utility"

void sub2(object objectParam1);
void sub1();

void sub2(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void sub1() {
	object oCanderous033 = GetObjectByTag("Canderous033", 0);
	sub2(oCanderous033);
	AssignCommand(oCanderous033, ActionMoveToObject(GetObjectByTag("BlackVulka035", 0), 0, 2.0));
}

void main() {
	ActionPauseConversation();
	ActionWait(5.0);
	ActionDoCommand(sub1());
	ActionWait(5.0);
	ActionResumeConversation();
}
