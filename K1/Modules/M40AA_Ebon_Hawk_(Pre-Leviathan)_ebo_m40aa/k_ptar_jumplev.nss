#include "k_inc_utility"

void main() {
	ActionPauseConversation();
	SetGlobalFadeOut(0.0, 0.5, 0.0, 0.0, 0.0);
	ActionWait(0.5);
	ActionResumeConversation();
}
