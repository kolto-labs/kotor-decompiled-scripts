#include "k_inc_utility"

void main() {
	SetGlobalNumber("Tar_JaniceDro", 30);
	SetGlobalFadeOut(0.0, 0.5, 0.0, 0.0, 0.0);
	DelayCommand(0.5, UT_TeleportPartyMember(GetFirstPC(), GetLocation(GetObjectByTag("tar02_wppc", 0))));
	ActionPauseConversation();
	ActionWait(1.0);
	ActionResumeConversation();
}
