#include "k_inc_kas"

void main() {
	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
	SetJaarakFreeGlobal(1);
	SetJaarakTrialLocal(0);
	ActionPauseConversation();
	DelayCommand(3.0, SetGlobalFadeIn(0.0, 3.0, 0.0, 0.0, 0.0));
	DelayCommand(3.0, ActionResumeConversation());
}
