#include "k_inc_utility"

void PerformDanceStep() {
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun0", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun1", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun2", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun3", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun0", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun1", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun2", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun3", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun0", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun1", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun2", 0), 1, 0.2);
	ActionMoveToObject(GetObjectByTag("tar03_wpdancerun3", 0), 1, 0.2);
	SetGlobalBoolean("TAR_DANCEGOOD", 0);
}

void main() {
	object oDancer = OBJECT_SELF;
	AssignCommand(GetFirstPC(), PerformDanceStep());
	ActionPauseConversation();
	ActionWait(1.0);
	ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("bibsurool", 0))));
	ActionPlayAnimation(16, 1.0, 3.0);
	ActionPlayAnimation(108, 1.0, 1.0);
	ActionPlayAnimation(16, 1.0, 3.0);
	ActionPlayAnimation(108, 1.0, 1.0);
	ActionPlayAnimation(16, 1.0, 2.0);
	ActionResumeConversation();
}
