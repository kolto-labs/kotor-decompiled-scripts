#include "k_inc_utility"

void sub1();

void sub1() {
	ActionMoveToObject(GetObjectByTag("tar03_wpdancebehind", 0), 0, 0.2);
	ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("bibsurool", 0))));
	if (UT_AbilityCheck(11, 1, GetFirstPC())) {
		ActionPlayAnimation(16, 1.0, 10.0);
		SetGlobalBoolean("TAR_DANCEGOOD", 1);
	}
	else {
		ActionPlayAnimation(16, 1.0, 7.0);
		ActionPlayAnimation(23, 1.0, 3.0);
		SetGlobalBoolean("TAR_DANCEGOOD", 0);
	}
}

void main() {
	object object1 = OBJECT_SELF;
	AssignCommand(GetFirstPC(), sub1());
	ActionPauseConversation();
	ActionWait(1.0);
	ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("bibsurool", 0))));
	ActionPlayAnimation(16, 1.0, 10.0);
	ActionResumeConversation();
}
