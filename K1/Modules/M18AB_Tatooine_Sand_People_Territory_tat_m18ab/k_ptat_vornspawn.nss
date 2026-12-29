#include "k_inc_utility"

void main() {
	object oTat_party0_jump = GetObjectByTag("tat_party0_jump", 0);
	object oTat_party1_jump = GetObjectByTag("tat_party1_jump", 0);
	object oTat_party2_jump = GetObjectByTag("tat_party2_jump", 0);
	object oTat_party0_jump2 = GetObjectByTag("tat_party0_jump2", 0);
	object oTat_party1_jump2 = GetObjectByTag("tat_party1_jump2", 0);
	object oTat_party2_jump2 = GetObjectByTag("tat_party2_jump2", 0);
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	UT_ActionPauseConversation(3.9);
	SetLockHeadFollowInDialog(oNPC, 1);
	DelayCommand(4.0, SetLockHeadFollowInDialog(oNPC, 1));
	DelayCommand(0.1, AssignCommand(oMember2, ActionMoveToLocation(GetLocation(oTat_party2_jump2), 1)));
	DelayCommand(0.2, AssignCommand(oNPC, ActionMoveToLocation(GetLocation(oTat_party0_jump2), 1)));
	DelayCommand(0.3, AssignCommand(oMember, ActionMoveToLocation(GetLocation(oTat_party1_jump2), 1)));
	DelayCommand(4.3, AssignCommand(oMember2, ClearAllActions()));
	DelayCommand(4.3, AssignCommand(oNPC, ClearAllActions()));
	DelayCommand(4.3, AssignCommand(oMember, ClearAllActions()));
	DelayCommand(4.5, UT_TeleportWholeParty(oTat_party0_jump, oTat_party1_jump, oTat_party2_jump));
}
