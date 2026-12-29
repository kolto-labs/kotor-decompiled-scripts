#include "k_inc_utility"

void main() {
	object oSaulkarath402 = GetObjectByTag("saulkarath402", 0);
	object oCarth = GetObjectByTag("carth", 0);
	object oBastila = GetObjectByTag("bastila", 0);
	SetCommandable(1, oCarth);
	AssignCommand(oCarth, ActionMoveToObject(oSaulkarath402, 1, 1.5));
	ActionPauseConversation();
	ActionWait(6.0);
	ActionResumeConversation();
}
