#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oCalo032 = GetObjectByTag("calo032", 0);
	object oBP_CALO_STOP = GetObjectByTag("BP_CALO_STOP", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	ActionPauseConversation();
	SetLockHeadFollowInDialog(oNPC, 0);
	SetLockHeadFollowInDialog(oPartyMember, 0);
	AssignCommand(oCalo032, ActionMoveToObject(oBP_CALO_STOP, 0, 1.0));
	DelayCommand(2.0, ActionResumeConversation());
}
