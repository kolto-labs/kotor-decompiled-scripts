#include "k_inc_debug"
#include "k_inc_utility"
#include "k_inc_generic"

void sub3();
void sub1();

void sub3() {
	ClearAllActions();
	ActionUseSkill(2, OBJECT_SELF, 0, OBJECT_INVALID);
}

void sub1() {
	Db_PostString("WALKING", 5, 5, 5.0);
	ClearAllActions();
	ActionForceMoveToObject(GetObjectByTag("lev40_wpjutecha", 0), 0, 1.0, 6.0);
}

void main() {
	object oLev40_jutech = GetObjectByTag("lev40_jutech", 0);
	AssignCommand(oLev40_jutech, sub1());
	AssignCommand(GetFirstPC(), sub3());
	ActionPauseConversation();
	ActionWait(6.0);
	ActionResumeConversation();
}
