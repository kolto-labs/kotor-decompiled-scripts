#include "k_inc_utility"

void main() {
	if (GetEncounterActive(GetObjectByTag("man28a_sel2", 0))) {
		ActionPauseConversation();
		ActionWait(0.5);
		ActionResumeConversation();
	}
}
