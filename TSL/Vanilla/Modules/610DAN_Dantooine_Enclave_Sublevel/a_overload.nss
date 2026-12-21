#include "k_inc_utility"

void main() {
	string sParam = GetScriptStringParameter();
	ActionPauseConversation();
	ActionWait(1.5);
	ActionDoCommand(UT_OverloadConduit(sParam, 10.0, 1));
	ActionWait(1.0);
	ActionWait(5.0);
	ActionResumeConversation();
}
