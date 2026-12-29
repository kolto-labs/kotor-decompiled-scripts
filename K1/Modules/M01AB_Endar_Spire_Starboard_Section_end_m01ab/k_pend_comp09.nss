#include "k_inc_utility"

void main() {
	DelayCommand(1.5, UT_OverloadConduit("Xterminal", 10.0, 0));
	ActionPauseConversation();
	ActionWait(5.0);
	ActionResumeConversation();
}
