#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	SetGlobalFadeOut(0.0, 3.0, 0.0, 0.0, 0.0);
	ActionPauseConversation();
	ActionWait(3.0);
	ActionResumeConversation();
}
