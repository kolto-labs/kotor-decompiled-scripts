#include "k_inc_dan"

void main() {
	StartDroid("a", 2);
	StartDroid("b", 2);
	ActionPauseConversation();
	ActionWait(3.0);
	ActionResumeConversation();
}
