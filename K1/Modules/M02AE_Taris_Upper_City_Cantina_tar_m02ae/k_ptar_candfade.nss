#include "k_inc_utility"

void main() {
	SetGlobalFadeOut(5.0, 1.0, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionWait(6.0);
	ActionResumeConversation();
}
