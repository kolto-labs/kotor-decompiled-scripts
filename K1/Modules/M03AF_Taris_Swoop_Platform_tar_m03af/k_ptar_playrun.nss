#include "k_inc_utility"

void main() {
	AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("tar03_wpflee", 0), 1, 1.0));
	SetGlobalFadeOut(1.5, 0.5, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
