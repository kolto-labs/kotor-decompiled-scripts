#include "k_inc_dan"

void main() {
	StartDroid("a", 3);
	StartDroid("b", 3);
	ActionPauseConversation();
	ActionWait(3.0);
	ActionResumeConversation();
}
