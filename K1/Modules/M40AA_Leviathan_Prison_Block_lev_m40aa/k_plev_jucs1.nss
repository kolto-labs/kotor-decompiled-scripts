#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	ClearAllActions();
	PlayAnimation(113, 1.0, 0.0);
}

void main() {
	object oLev40_jutech = GetObjectByTag("lev40_jutech", 0);
	AssignCommand(oLev40_jutech, sub1());
	ActionPauseConversation();
	ActionWait(2.0);
	ActionResumeConversation();
}
