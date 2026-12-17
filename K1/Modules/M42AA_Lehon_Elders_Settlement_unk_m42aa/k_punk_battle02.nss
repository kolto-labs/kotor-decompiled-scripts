#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	ActionPauseConversation();
	ActionInteractObject(GetObjectByTag("unk43_ranclever", 0));
	ActionWait(3.0);
	ActionDoCommand(ActionPlayAnimation(11, 1.0, 2.0));
	ActionResumeConversation();
}
