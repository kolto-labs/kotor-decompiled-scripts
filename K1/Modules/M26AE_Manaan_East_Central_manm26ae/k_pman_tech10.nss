#include "k_inc_utility"

void main() {
	UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
	ActionPauseConversation();
	ActionMoveToObject(GetObjectByTag("wp_man26_tech", 0), 0, 1.0);
	ActionResumeConversation();
}
