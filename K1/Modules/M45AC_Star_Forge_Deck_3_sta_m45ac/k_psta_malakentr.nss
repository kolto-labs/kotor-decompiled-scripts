#include "k_inc_debug"

void main() {
	object oSta_45darthMalak = GetObjectByTag("sta_45darthMalak", 0);
	object oSta_way_malak = GetObjectByTag("sta_way_malak", 0);
	ActionPauseConversation();
	AssignCommand(oSta_45darthMalak, ActionMoveToObject(oSta_way_malak, 1, 1.0));
	ActionWait(3.0);
	Db_PostString("Fourth node.", 6, 6, 5.0);
	ActionResumeConversation();
}
