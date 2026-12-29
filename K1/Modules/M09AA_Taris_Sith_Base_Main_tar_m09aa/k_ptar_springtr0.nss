#include "k_inc_utility"

void sub4();

void sub4() {
	SignalEvent(GetObjectByTag("tar09_shielddrd", 0), EventUserDefined(3000));
}

void main() {
	object oTar09_shielddrd = GetObjectByTag("tar09_shielddrd", 0);
	UT_TeleportWholeParty(GetObjectByTag("tar09_wppartya", 0), GetObjectByTag("tar09_wppartyb", 0), GetObjectByTag("tar09_wppartyc", 0));
	ChangeToStandardFaction(oTar09_shielddrd, 5);
	AssignCommand(oTar09_shielddrd, ActionPlayAnimation(108, 1.0, 0.0));
	AssignCommand(GetArea(OBJECT_SELF), sub4());
	ActionPauseConversation();
	ActionWait(3.0);
	ActionResumeConversation();
}
