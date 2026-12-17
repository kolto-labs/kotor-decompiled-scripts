#include "k_inc_utility"

void main() {
	ActionPauseConversation();
	ActionWait(1.5);
	ActionDoCommand(UT_OverloadConduit("Xterminal", 10.0, 1));
	ActionWait(1.0);
	ActionWait(3.5);
	ActionResumeConversation();
}
