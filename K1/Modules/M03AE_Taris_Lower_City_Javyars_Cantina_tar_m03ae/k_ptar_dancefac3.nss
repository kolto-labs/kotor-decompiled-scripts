#include "k_inc_utility"

void PerformDanceStep() {
	ActionMoveToObject(GetObjectByTag("lynsekla", 0), 0, 0.1);
	if (UT_AbilityCheck(20, ABILITY_DEXTERITY, GetFirstPC())) {
		ActionPlayAnimation(16, 1.0, 2.0);
		ActionPlayAnimation(114, 1.0, 1.0);
		ActionPlayAnimation(16, 1.0, 2.0);
		ActionPlayAnimation(109, 1.0, 1.0);
		ActionPlayAnimation(17, 1.0, 2.0);
		ActionPlayAnimation(114, 1.0, 1.0);
		ActionPlayAnimation(16, 1.0, 2.0);
		SetGlobalBoolean("TAR_DANCEGOOD", 1);
	}
	else {
		ActionPlayAnimation(16, 1.0, 2.0);
		ActionPlayAnimation(114, 1.0, 1.0);
		ActionPlayAnimation(16, 1.0, 2.0);
		ActionPlayAnimation(109, 1.0, 1.0);
		ActionPlayAnimation(17, 1.0, 2.0);
		ActionPlayAnimation(23, 1.0, 3.0);
		SetGlobalBoolean("TAR_DANCEGOOD", 0);
	}
}

void main() {
	object oDancer = OBJECT_SELF;
	AssignCommand(GetFirstPC(), PerformDanceStep());
	ActionPauseConversation();
	ActionWait(1.0);
	ActionPlayAnimation(16, 1.0, 2.0);
	ActionPlayAnimation(114, 1.0, 1.0);
	ActionPlayAnimation(16, 1.0, 2.0);
	ActionPlayAnimation(109, 1.0, 1.0);
	ActionPlayAnimation(17, 1.0, 2.0);
	ActionPlayAnimation(114, 1.0, 1.0);
	ActionPlayAnimation(16, 1.0, 2.0);
	ActionResumeConversation();
}
