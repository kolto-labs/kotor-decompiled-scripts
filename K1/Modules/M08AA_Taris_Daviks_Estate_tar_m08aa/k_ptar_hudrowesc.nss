#include "k_inc_utility"

void main() {
	object object1 = OBJECT_SELF;
	ActionPauseConversation();
	ActionForceMoveToObject(GetObjectByTag("tar08_hudrowesc", 0), 1, 1.0, 6.0);
	ActionResumeConversation();
}
