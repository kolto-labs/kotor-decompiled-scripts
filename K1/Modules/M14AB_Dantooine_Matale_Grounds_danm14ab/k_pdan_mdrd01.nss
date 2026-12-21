#include "k_inc_dan"

void main() {
	if (HasNeverTriggered()) {
		SignalEvent(GetArea(OBJECT_SELF), EventUserDefined(100));
		ActionPauseConversation();
		ActionWait(10.0);
		ActionResumeConversation();
	}
}
