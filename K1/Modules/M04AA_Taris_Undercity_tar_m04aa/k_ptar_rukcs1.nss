#include "k_inc_utility"

void main() {
	
	ActionPauseConversation();
	ActionWait(1.0);
	ActionResumeConversation();
	
	SetGlobalFadeOut(0.0, 1.0);
}
