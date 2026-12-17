#include "k_inc_utility"

void main() {
	object oRepublicso = GetObjectByTag("republicso", 0);
	AssignCommand(oRepublicso, ActionMoveToObject(GetObjectByTag("tar04_wpreprun", 0), 1, 1.0));
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
