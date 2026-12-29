#include "k_inc_utility"

void main() {
	ActionPauseConversation();
	ActionJumpToLocation(GetLocation(GetObjectByTag("priswp2", 0)));
	ActionMoveToLocation(GetLocation(GetObjectByTag("priswp3", 0)), 1);
	ActionResumeConversation();
}
